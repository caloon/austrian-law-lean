# Richtlinien und Erlässe im Projekt: Machbarkeits- und Konzeptbericht (BMF-Findok als erste Gruppe)

> **Stand der Umsetzung (14. Dezember 2026):** R1 (Werkzeug, Register, Gate), R2 (Webseite „Richtlinien“) und R3 (`Grundlagen/Richtlinie.lean`, Anwendung auf geerbte Wohnung, Wertpapiere und Wegzug samt Fragen) sind umgesetzt; das Register hat 22 Stellen aus fünf Richtlinien. Offen sind weitere Richtlinien und Randzahlen, die `--xml`-Gegenprobe und weitere Fragen zur Verwaltungspraxis.
> **Stand der Entscheidungen (13. Dezember 2026):**
> Entschieden: Die Richtlinien kommen als eigene, gekennzeichnete Ebene auf eine Seite „Richtlinien“, die BMF-Findok ist darauf eine Unterseite
> (weitere Gruppen sollen ohne Umbau dazukommen). Lizenz: Der Datensatz „Finanzdokumentation (Findok)“ auf data.gv.at (alle sechs Verteilungen CC0 1.0,
> geprüft am 12. 12. 2026) trägt die Nutzung; die Namensnennung „Quelle: Bundesministerium für Finanzen, Findok“ geben wir trotzdem an. Die in Abschnitt 5f
> vorgesehene Anfrage beim BMF (R0) und die Frage 1 in Abschnitt 6 entfallen, wir fragen niemanden an. Jede Richtlinienstelle bekommt ein Abrufdatum.
> Abschnitt 6 (Fragen 2 bis 7: Umfang des Textes, Reihenfolge der Richtlinien, Spannungs-Format, Ordnername, Gate, Hinweis auf der Seite) ist noch offen
> und wird bei R1 entschieden. *Inoffiziell, keine Rechtsauskunft.*

*Inoffiziell, keine Rechtsauskunft.* Stand dieses Berichts: 12. 12. 2026. Alle Abrufe, die unten mit „abgerufen“ stehen, wurden am **12. 12. 2026**
gemacht (höflich, mit eigenem User-Agent, zwei bis vier Sekunden Pause, rund 30 Anfragen insgesamt; ein einziger größerer Download:
das offizielle XML-Paket der EStR 2000, 13 MB). Beim Abruf wurde im Repo nichts geändert.

Der Bericht folgt Haralds Ergänzungen vom selben Tag: Die Webseite heißt **„Richtlinien“** (Oberseite mit Rechtsstatus und Übersicht);
die BMF-Findok ist nur die **erste Gruppe** darunter, weitere Gruppen (BMJ, andere Ministerien, Erlässe) sollen ohne Umbau
dazukommen können. Das Quellenformat und das Werkzeug sind darauf ausgelegt (Abschnitt 5).

## 0. Kurzfassung

* **Zugang:** Machbar. Die Findok hat keine `robots.txt`-Sperre und stellt Richtlinien in Fassungen mit Gültigkeitszeitraum bereit. Es gibt zwei Wege:
  (a) das **dokumentierte XML-Paket** je Richtlinie (ZIP, wöchentlich neu erzeugt, mit Randzahlen, Fassungen und Korrekturdatum) und
  (b) eine **nicht dokumentierte JSON-Schnittstelle** hinter der Webseite (klein, ein Kapitel pro Abruf, gut für Einzelstellen).
* **Lizenz:** Die Findok-Hilfe sagt ausdrücklich **CC BY 4.0** („soweit nicht ausdrücklich anders angegeben“), mit vorgeschriebener Namensnennung
  (`Quelle: Bundesministerium für Finanzen, Findok`) und Änderungshinweis. Das deckt wörtliche Zitate und Wiedergabe auf der Webseite. Es gibt
  Widersprüche in den Randtexten (data.gv.at sagt CC0, das BMF-Impressum sagt „urheberrechtlich geschützt“, Nachdruck außer kommerziell mit Quelle),
  und § 7 UrhG (amtliche Erlässe sind frei) ist für Richtlinien nicht sicher einschlägig. Ergebnis: Zitieren und Auszüge sind sicher, die Seite muss die Namensnennung tragen.
* **Rechtsstatus:** Belegt: Richtlinien sind Auslegungsbehelfe ohne Außenwirkung (so sagen es die EStR selbst), der VwGH
  gibt ihnen unter Treu und Glauben keine Wirkung wie einer Einzelauskunft; echten Vertrauensschutz gibt es nur für „Amtliche Veröffentlichungen“ (Findok) und für den Auskunftsbescheid (§ 118 BAO).
* **Annahme Haralds korrigiert:** Richtlinien sind in der Findok **versioniert** (Fassungen mit Gültigkeitsdatum, frühere Fassungen abrufbar). Stille Änderungen
  gibt es trotzdem: Die Metadaten der EStR-Kapitel zeigen bei 490 von 3627 Kapitelfassungen ein Korrekturdatum, das mehr als 30 Tage nach der Aufnahme liegt. Hash je Randzahl bleibt daher sinnvoll.
* **Konzept:** Ein Register `quellen/richtlinien/<gruppe>.json` (Stelle, Fassung, Abrufdatum, Hash, Wortlaut), ein Werkzeug `tools/richtlinien.py` mit Adapter
  `tools/richtlinien_findok.py`, eine Erweiterung von `verify/check_sources.sh` (offline), im Modell das Ergebnis getrennt „nach Gesetz / nach Richtlinie“, und die Seite `site/richtlinien/`.
* **Paketplan:** R1 Werkzeug und Quellenformat (mit Bestandsaufnahme der acht Dateien, die schon Richtlinien zitieren), R2 Webseite, R3 Anwendung auf drei EStG-Module. Davor eine Anfrage beim BMF zur Schnittstelle (Abschnitt 6).

## 1. Was ist die Findok?

### 1.1 Aufbau

* **Findok** = Finanzdokumentation des BMF, `https://findok.bmf.gv.at/` (Weiterleitung auf `/findok`). Eine Angular-Webanwendung („Findok2024“, Version 1.13 vom 2. 12. 2025, Hilfe „Versionsinformationen“, abgerufen 12. 12. 2026).
  Die BMF-Seite `https://www.bmf.gv.at/public/informationen/findok.html` (abgerufen 12. 12. 2026) beschreibt sie als „umfassende, aktuelle und kostenfreie Informationsquelle für Rechtsfragen zu Steuern und Zoll“ mit
  „Auslegungsbehelfen des BMF“, Entscheidungen des BFG und des UFS; die Rechtsgrundlage selbst (Gesetzestext) wird nicht abgebildet, es gibt Links ins RIS.
* **Dokumenttypen des BMF** (Findok-Hilfe „Inhalt der Findok“, abgerufen 12. 12. 2026):
  * **Richtlinien**: „konstante Nachschlagewerke, die die Rechtsmeinung des BMF zu einem gesamten Rechtsgebiet abdecken“; Änderungen werden eingearbeitet und gekennzeichnet (Wartungserlass als eigenes Dokument).
  * **Erlässe**: „Einzelne Verwaltungsanordnungen oder -vorschriften des BMF“.
  * **Informationen**: „Fachinformation des Finanzressorts“; seit 2021 stehen allgemeine Fachinformationen der Zentralen Fachstelle auf `bmf.gv.at` unter *Rechtsnews / Steuern - Rechtsnews / Aktuelle Informationen und Erlässe / Fachinformationen*, nicht mehr in der Findok.
  * **EAS** (Express-Antwort-Service, internationales Steuerrecht).
  * **Amtliche Veröffentlichungen** (Nachfolger des Amtsblatts der Österreichischen Finanzverwaltung, AÖF, seit 2014): verpflichtende Kundmachungen und „Erlässe des BMF, die mit besonderem Vertrauensschutz versehen sind“, mit eigener Nummer („BMF AV-Nr.“).
  * **Zoll-Rechtsgrundlagen** (konsolidierte EU-Texte), dazu BFG- und UFS-Entscheidungen und (als Fremdinhalt) RIS-Bundesrecht und VwGH.
* **Richtlinienverzeichnis** (Hilfe „Richtlinienverzeichnis“, abgerufen 12. 12. 2026; JSON `…/findok/api/richtlinien/materieGruppe`, abgerufen 12. 12. 2026): 213 Einträge in den Gruppen *Steuer, Finanzstraf-/Verfahrensrecht* (27), *Zoll* (182), *Zoll-Rechtsgrundlage* (4).
  Die Steuerrichtlinien sind: EStR 2000 (24 Fassungen, aktuell ab 21. 4. 2026), LStR 2002 (26; ab 18. 12. 2025), UStR 2000 (23; ab 25. 11. 2026), KStR 2013 (9; ab 31. 1. 2025), UmgrStR 2002 (15; ab 16. 12. 2025), VPR 2021 (2; ab 11. 3. 2025),
  VereinsR 2001, StiftR 2009, LRL 2012 (Liebhaberei), InvFR 2018 (1 Fassung, ab 19. 7. 2018), GebR 2025, KfzBStR 2021, PV-Erlass (ab 30. 7. 2025), RAE (Abgabeneinhebung), ZustRL, Kassenrichtlinie 2012, EnAbgR, FlugAbgR, GMSR, NeuFöR, FoPR 2027, Arbeitsrichtlinien Verbrauchsteuern (VS-…) u. a.
  **Nicht im Verzeichnis gefunden:** „GmbH-Richtlinien“ und „BAO-Richtlinien (AÖBF)“; zu BAO gibt es nur Amtliche Veröffentlichungen und Erlässe (nicht weiter gesucht). Alle 27 Steuerrichtlinien haben `publizitaetBezeichnung = null` (keine Kennzeichnung als Amtliche Veröffentlichung); was das rechtlich heißt, ist nicht geprüft.
* **Rz-Zählung:** Randzahlen (Rz) laufen nummernweise je Kapitel, Einfügungen erhalten Buchstaben (EStR: Rz 101, 101a, 101b; Rz 6103 bis 6103f; Rz 2518b). Gesehen nur in den EStR; für UStR, LStR, KStR nicht abgerufen.

### 1.2 Formate, Adressen, Fassungen

* **HTML** (in der Anwendung, Volltext je Kapitel), **PDF** je Fassung (`findok/resources/pdf/<uuid>/<Findok-Nr>.<Fassungsnr>.1.pdf`, so zitiert das Repo schon heute), **XML-ZIP** je Richtlinie (siehe 1.3).
* **Stabile Kennungen** (aus der JSON-Schnittstelle, abgerufen 12. 12. 2026): `konsehId` (eine UUID je Richtlinie, bleibt über Fassungen gleich; EStR 2000: `84151ffc-ddf3-43d5-8f8a-85a18102226f`), `dokumentId` (je Fassung), `segmentId` (je Kapitel **und** Fassung, ändert sich also mit jeder Fassung), Findok-Nr (EStR: 19973) mit Fassungsnummer.
* **Offiziell dokumentierte Links** (Hilfe „Verlinkung“, abgerufen 12. 12. 2026): `https://findok.bmf.gv.at/findok?abkz=estr 2000` (immer die aktuelle Fassung), mit `&fassung=JJJJMMTT` eine feste Fassung, `…?segmentId=<uuid>#RZ_6103e` auf eine Randzahl. „Eine Kombination der Parameter ‚abkz‘ und ‚#RZ_‘ ist derzeit noch nicht möglich.“ Ein Permalink-Werkzeug gibt es nicht. Ein Link mit `abkz` ohne `fassung` ändert sich also still mit jeder Novelle: **im Register immer `fassung=` oder `segmentId` speichern.**
* **Stand-Datum im Dokument:** Ja. Jede Fassung hat Titel „Richtlinie des BMF vom 21.04.2026, GZ 2026-0.265.879“, `inkraftVon`/`inkraftBis`, „In Findok veröffentlicht am 27.04.2026“, `aufgenommen am`. Der Wartungserlass ist je Fassung verknüpft (`verweisArtBezeichnung: Wartungserlass`, `bezugDokumentId`).
* **Änderungshistorie:** Ja, doppelt. (1) Frühere Fassungen mit Gültigkeitszeitraum (Hilfe „Abruf früherer Fassungen“). (2) „Findok-Änderungsübersicht“: je Kapitel ein Flag `changed` je Fassung; im XML stehen gelöschte Textteile als `<span class="deleted">` (müssen vor dem Hash entfernt werden, sonst ändert die Markierung den Hash).
* **Wartungserlässe** „treten in der Regel sofort nach ihrer Veröffentlichung außer Kraft und haben somit nur eine sehr kurze, fiktive Gültigkeit“ (Hilfe „Richtlinienverzeichnis“); der Inhalt steckt dann in der neuen Fassung der Richtlinie. Für EStR 2000 sind Fassungen 17 (7. 5. 2018) bis 24 (21. 4. 2026) je einem Wartungserlass zugeordnet.
* **Stille Änderungen (Befund):** Im XML-Paket der EStR 2000 (abgerufen 12. 12. 2026; 3627 Kapitelfassungen) haben 866 ein `korrdat` (Korrekturdatum), bei 490 liegt es mehr als 30 Tage nach der Aufnahme (`neuzdat`). Beispiel: Kapitel 20.1.1.3 in Fassung 19 (gültig ab 6. 5. 2021) wurde am 30. 3. 2023 korrigiert. Ob sich dabei der Text oder nur Metadaten änderten, sagen die Felder nicht. Die Hilfe „Dokumentenweitergabe“ bestätigt: „Änderungen oder Korrekturen an einem Findok-Dokument“ kommen nach der wöchentlichen XML-Erzeugung vor. **Kapitelebene reicht für die Drift-Erkennung nicht:** Das Kapitel mit Rz 2518b wurde in Fassung 24 (21. 4. 2026) neu aufgelegt, der Text von Rz 2518b ist in allen acht Fassungen seit 2018 derselbe (verglichen im XML).

### 1.3 Offene Schnittstellen

| Weg | Befund (abgerufen 12. 12. 2026) | Eignung |
|---|---|---|
| `robots.txt` | `https://findok.bmf.gv.at/robots.txt` leitet auf `/findok/robots.txt`, das liefert nur die Startseite der Anwendung (HTTP 200, `text/html`, 54 012 Byte): **keine Regeln**. `https://www.bmf.gv.at/robots.txt`: `User-agent: *`, `Disallow: /401`, `Disallow: /401.html`. | eingehalten: nichts gesperrt, trotzdem höflich |
| Sitemap | `https://www.bmf.gv.at/sitemap.xml` (2410 Seiten, abgerufen), ohne Findok-Dokumente; für die Findok keine Sitemap | nur für `bmf.gv.at`-Informationsseiten |
| RSS/„Neu in Findok“ | Seiten „Neu (BMF)“ und „Neu (BFG)“ in der Anwendung, Schnittstellen `…/api/neueDokumente`, `…/api/neuInFindok/sync` (nicht abgerufen) | möglich für Wartungserlass-Meldung, ungeprüft |
| **XML-Download** | Je Dokument ein ZIP, z. B. `https://findok.bmf.gv.at/findok/iwg/19/19973/19973.zip` (EStR 2000, 13 320 838 Byte, `Last-Modified` 11. 12. 2026). Hilfe „Dokumentenweitergabe“: wöchentlich in der Nacht auf Freitag neu erzeugt; bei Richtlinien alle Fassungen (Grundkategorien, Segmente mit Inhalt, Grafiken). Darin `19973.[alle FSG].xml` (74 MB, Text je Kapitelfassung mit Randzahlen, `inkraftvon`, `inkraftbis`, `korrdat`, `lastchangedat`, `fsgnr`) und `19973.GK.[alle FSG].xml` (Metadaten). | **dokumentiert und lizenziert**, schwer (13 MB je Richtlinie), gut für Bestandsaufnahme und Gegenprobe |
| **Bestandslisten IWG 2022** | Link im Findok-Kopf; „Auflistung aller in Findok enthaltenen Dokumente“, wöchentlich, frei im Internet; auf data.gv.at als Datensatz „Finanzdokumentation (Findok)“ (`0a05c52d-f896-4eaf-a475-b914ab29c33a`, geändert 10. 6. 2024) mit sechs HTML-Verteilungen | Verzeichnis, kein Volltext |
| **JSON-Schnittstelle** hinter der Anwendung | `…/findok/api/richtlinien/materieGruppe` (alle Richtlinien samt Fassungen, 887 KB), `…/api/volltext/abkz?abkz=estr 2000` (Inhaltsverzeichnis samt Kapitel-IDs, 1,07 MB), `…/api/volltext?segmentId=<uuid>` (ein Kapitel als HTML, 0,59 MB). Zwei Abrufe desselben Kapitels im Abstand von vier Sekunden waren Byte für Byte gleich. | **nicht dokumentiert**, kann sich ohne Ankündigung ändern; leicht, gut für Einzelstellen |

Es gibt **keine** veröffentlichte Nutzungsbedingung für die JSON-Schnittstelle. Der Weg (b) steht auf keiner Hilfeseite; er ist das, was die Webseite selbst benutzt. Empfehlung in Abschnitt 6: zuerst beim BMF nachfragen, bis dahin das Werkzeug so bauen, dass es **beide Wege** kann (XML als Standard für die Prüfung, JSON nur für das gezielte Nachsehen einer Stelle).

## 2. Nutzungsbedingungen und Lizenz

### 2.1 Die Aussagen im Einzelnen

1. **Findok-Hilfe „Download von Dokumenten“** (`…/hilfe/EFSZ/BMF/FINDOK-INT-2/BENUTZERUNTERST-TZUNG/Dokumentendownload.html`, abgerufen 12. 12. 2026), Überschrift „Nutzungsbedingungen für den Download von Findok-Dokumenten (Schaltfläche ‚XML‘)“: „Die in Findok bereitgestellten Dokumente werden, **soweit nicht ausdrücklich anders angegeben, unter der Creative Commons Namensnennung 4.0 International (CC BY 4.0)** veröffentlicht. […] Dies gilt auch für eine kommerzielle Nutzung. Eine gesonderte Genehmigung des Bundesministeriums für Finanzen (BMF) ist hierfür grundsätzlich nicht erforderlich.“
   Pflichtangaben: „Quelle: Bundesministerium für Finanzen, Findok“; „Lizenz: Creative Commons Namensnennung 4.0 International (CC BY 4.0)“; „Lizenzverweis: https://creativecommons.org/licenses/by/4.0/deed.de“; „Bei Bearbeitungen oder sonstigen Veränderungen der Inhalte ist darauf hinzuweisen, dass Änderungen vorgenommen wurden.“
   Einschränkungen: keine Marken-/Kennzeichenrechte, „die Verwendung von Bezeichnungen, Logos oder sonstigen Kennzeichen des BMF darf nicht den Eindruck erwecken, dass eine Unterstützung, Billigung oder sonstige Verbindung durch das BMF besteht“; keine Gewährleistung; **Rechte Dritter** sind nicht umfasst (z. B. Urheberrechte an einzelnen Inhalten, die das BMF nicht geklärt hat).
2. **Hilfe „Dokumentenweitergabe“** (abgerufen 12. 12. 2026): Die Findok setzt das **IWG 2022** (BGBl. I Nr. 116/2022) um, u. a. mit den Bestandslisten; Verweis auf die Nutzungsbedingungen „bevor Sie Findok-Dokumente herunterladen“.
3. **data.gv.at-Metadaten** des Datensatzes „Finanzdokumentation (Findok)“ (abgerufen 12. 12. 2026, über die Suchschnittstelle `data.gv.at/api/hub/search`): Alle sechs Verteilungen (Richtlinien, Amtliche Veröffentlichungen, Erlässe und Informationen, EAS, BFG, UFS) tragen die Lizenz **CC0 1.0** (`creativecommons.org/publicdomain/zero/1.0/`). **Widerspruch** zu Punkt 1. Für uns gilt vorsichtshalber die strengere Aussage (CC BY, mit Namensnennung).
4. **BMF-Impressum** (`https://www.bmf.gv.at/public/impressum.html`, abgerufen 12. 12. 2026): „Für alle Angaben auf dieser Website besteht Urheberrechtsschutz und Haftungsausschluss.“ „Die in diesem Internet-Angebot veröffentlichten Beiträge sind urheberrechtlich geschützt. Alle Rechte bleiben vorbehalten. **Außer zu kommerziellen Zwecken ist bei Quellenangabe ein Nachdruck gestattet.**“ Das gilt der Wortlaut nach für `bmf.gv.at` (Informationsseiten, Rechtsnews, Fachinformationen), nicht ausdrücklich für die Findok. Die Datenschutzseite (`…/public/datenschutz.html`) enthält nichts zu Urheberrecht oder Weiterverwendung.
5. **Findok-Seite auf bmf.gv.at** und **Nutzung ohne Anmeldung:** „eine Anmeldung ist nicht erforderlich“; Verweise auf die Findok dürfen „unbeschränkt mit Quellenangabe“ gesetzt werden (Hilfe „Verlinkung“).

### 2.2 § 7 UrhG

Wortlaut (`python3 tools/ris.py "Urheberrechtsgesetz" § 7`, `NOR12024408`, Fassung 12. 12. 2026): „Gesetze, Verordnungen, **amtliche Erlässe**, Bekanntmachungen und Entscheidungen sowie ausschließlich oder vorwiegend zum amtlichen Gebrauch hergestellte amtliche Werke der im § 2 Z 1 oder 3 bezeichneten Art genießen keinen urheberrechtlichen Schutz.“
Rechtsprechung (`ris.py judikatur "UrhG §7"`, Justiz, vier Treffer): OGH RS0076589 (4 Ob 306/86; 14 Os 70/88): „amtlich“ ist ein Werk nur, wenn es „einer mit der Erfüllung öffentlicher, hoheitlicher Aufgaben betrauten Stelle zuzurechnen ist, welche erkennbar für seinen Inhalt verantwortlich zeichnet“; RS0076583: Gutachten eines nichtamtlichen Sachverständigen ist kein amtliches Werk.
**Was das für Richtlinien heißt, ist unsicher:** Das BMF ist eine solche Stelle und zeichnet erkennbar verantwortlich. Ob eine Richtlinie ein „amtlicher Erlass“ ist (sie wird in der Praxis als Erlass an die Finanzverwaltung erlassen und ist so betitelt, zugleich ist sie ein öffentliches Nachschlagewerk) oder ein „zum amtlichen Gebrauch hergestelltes amtliches Werk“ (Richtlinien wenden sich auch an Steuerpflichtige und Berater) oder keins von beiden, habe ich in der Rechtsprechung nicht gefunden; eine Entscheidung zu Richtlinien oder Wartungserlässen kam nicht. **Ergebnis:** § 7 UrhG spricht eher für Freiheit des Textes, trägt aber allein nicht; die Erlaubnis kommt aus der Findok-Lizenz (CC BY).
Für Fremdinhalte in den Richtlinien (zitierte Entscheidungen sind selbst frei, eingebettete Grafiken, Abdrucke aus Büchern) bleibt die Ausnahme „Rechte Dritter“; die IWG-Ausnahme für Dokumente mit „geistigem Eigentum Dritter“ (§ 3 Abs 1 Z 4 IWG 2022, `NOR40246427`) ist dieselbe Linie. Bei Zitaten aus Fachinformationen auf `bmf.gv.at` zusätzlich das Zitatrecht (§ 42f Abs 1 Z 3 UrhG, `NOR40241393`: „einzelne Stellen eines veröffentlichten Sprachwerkes in einem selbstständigen neuen Werk“; kommt nur bei Kurzzitaten in Betracht).
**IWG 2022** (`ris.py … § 2, § 5`): Öffentliche Stellen „haben die Weiterverwendung von Dokumenten in ihrem Besitz […] gemäß den §§ 7 bis 13 für kommerzielle und nicht kommerzielle Zwecke zu ermöglichen“ (§ 5 Abs 1, `NOR40246429`); § 2 Abs 2: „kein Anspruch auf Zugang zu Dokumenten“. Das stützt die Weiterverwendung, ersetzt aber nicht die Lizenzbedingungen. Weitere Paragraphen des IWG (Bedingungen, Entgelt, Lizenzen) nicht gelesen.

### 2.3 Ergebnis: Was dürfen wir?

* **Wörtliche Zitate und Auszüge aus Findok-Richtlinien, -Erlässen und -Informationen** in Lean-Köpfen, `site/` und im Register wiedergeben: **ja**, unter CC BY 4.0 (auch ganze Randzahlen, auch kommerziell, auch bearbeitet). Bedingungen: (1) Namensnennung und Lizenzangabe wie vorgegeben, **sichtbar auf der Seite „Richtlinien“ und auf der Gruppenseite BMF** und im Register je Stelle; (2) bei Kürzungen oder Normalisierungen („Änderungen“) ein Hinweis (`[…]`, „Text normalisiert, Formatierung entfernt“); (3) nichts, was nach Unterstützung durch das BMF aussieht (kein BMF-Logo, kein „offiziell“); (4) Fremdinhalte (Grafiken, Abdrucke) nicht übernehmen; (5) Abrufdatum und Fassung je Stelle.
* **Texte von `bmf.gv.at`** (Informationsseiten, Fachinformationen): nur kurze Zitate mit Quelle; die Gestattung gilt nach dem Impressum „außer zu kommerziellen Zwecken“, und ob das Projekt (öffentlich, MIT/CC-ähnlich lizenziert) darunter fällt, ist unklar. Die Findok-Fassung eines Erlasses ist vorzuziehen.
* **Offen bleibt:** der Widerspruch CC BY (Findok-Hilfe) gegen CC0 (data.gv.at) gegen „urheberrechtlich geschützt“ (Impressum der Website). Wir halten uns an die Findok-Hilfe. **Empfehlung:** vor der Veröffentlichung eine kurze Anfrage beim BMF (Abschnitt 6, Frage 1).
* In `LICENSE`/README des Projekts kommt ein Satz dazu: „Texte aus der BMF-Findok: Quelle: Bundesministerium für Finanzen, Findok, CC BY 4.0; Änderungen vorgenommen.“

## 3. Rechtsstatus (nur Belegtes)

1. **Selbstverständnis der Richtlinie.** EStR 2000, Kapitel „Einleitung“ (Findok, Fassung seit 7. 5. 2018, aus dem XML-Paket abgerufen 12. 12. 2026): „Die Einkommensteuerrichtlinien 2000 (EStR 2000) stellen einen **Auslegungsbehelf** zum Einkommensteuergesetz 1988 dar, der im Interesse einer einheitlichen Vorgangsweise mitgeteilt wird. **Über die gesetzlichen Bestimmungen hinausgehende Rechte und Pflichten können aus den Richtlinien nicht abgeleitet werden.** **Bei Erledigungen haben Zitierungen mit Hinweisen auf diese Richtlinien zu unterbleiben.**“ Weiter: „Die EStR 2000 sind als Zusammenfassung des geltenden Einkommensteuerrechts und damit als Nachschlagewerk für die Verwaltungspraxis und die betriebliche Praxis anzusehen.“ (Die Einleitungen der anderen Richtlinien nicht gelesen.)
   Die Findok-Hilfe nennt sie „Rechtsmeinung des BMF“ (s. o.).
2. **Keine Bindung der Gerichte, Bindung nur nach innen (Weisung).** Im Repo schon belegt: `AustrianLawLean/Grundlagen/Auslegungsquellen.lean` (Art 20 Abs 1 B-VG; OGH RS0109975, 9 ObA 96/22s: „Verwaltungsverordnungen“ „keine für Gerichte verbindliche Rechtsquelle“; VfGH V 95/2021, V 27/2024 zur Abgrenzung Erlass gegen Verordnung). Hier nicht neu geprüft, nur übernommen.
3. **VwGH zu Richtlinien (RIS, `ris.py judikatur "BAO §114" --suchworte "Richtlinien Treu Glauben" --gericht Vwgh`, abgerufen 12. 12. 2026):**
   * Rechtssatz zu 2007/15/0253 (2. 2. 2010; `JWR_2007150253_20100202X02`): „Der Liebhabereierlass, AÖF 1993/178, und die Richtlinien zum Grundsatz von Treu und Glauben stellen keine maßgebende Rechtsquelle dar […].“
   * Rechtssatz zu 2005/15/0012 (25. 10. 2006; `JWR_2005150012_20061025X02`): „Erlässen oder Richtlinien ist unter dem Gesichtspunkt von Treu und Glauben nicht eine vergleichbare Wirkung beizumessen wie einer verbindlichen Zusage oder Auskunft für den Einzelfall, weil der Grundsatz von Treu und Glauben ein konkretes Verhältnis zwischen dem Abgabepflichtigen und der Abgabenbehörde voraussetzt […].“ Stammrechtssatz aus 87/14/0091 (8. 9. 1992, VwSlg 6707 F/1992), gleich in 91/14/0129, 91/15/0083, 93/14/0086, 97/15/0005 (22. 9. 1999), 99/15/0119 (22. 5. 2002), alle mit Norm BAO § 114 und § 115 Abs 1.
   Das ist **Rechtsprechung**, nicht Wortlaut; „Treu und Glauben“ steht nicht im Wortlaut des § 114 BAO (Text gelesen: Gleichmäßigkeit der Behandlung, Erhebung), die Rechtssätze ordnen ihn dort ein.
4. **Wo es Vertrauensschutz gibt.**
   * **Auskunftsbescheid** § 118 BAO (`NOR40254848`, abgerufen 12. 12. 2026): „Es besteht ein Rechtsanspruch darauf, dass die im Auskunftsbescheid vorgenommene abgabenrechtliche Beurteilung der Erhebung der Abgaben zugrunde gelegt wird, wenn der verwirklichte Sachverhalt von jenem […] nicht oder nur unwesentlich abweicht“ (Abs 7); nur für die Gegenstände des Abs 2 (Umgründungen, Unternehmensgruppen, internationales Steuerrecht, Umsatzsteuerrecht, Missbrauch). Das ist **kein** Schutz durch eine Richtlinie.
   * **Billigkeit:** § 3 Z 2 lit b der Verordnung des BMF über die Unbilligkeit der Einhebung im Sinn des § 236 BAO (BGBl. II Nr. 435/2005 idF II Nr. 236/2019, `NOR40216988`): Sachliche Unbilligkeit liegt insbesondere vor, soweit die Geltendmachung „in Widerspruch zu nicht offensichtlich unrichtigen Rechtsauslegungen steht, die […] b) vom Bundesministerium für Finanzen im Amtsblatt der österreichischen Finanzverwaltung oder im Internet als **Amtliche Veröffentlichung** in der Findok veröffentlicht wurden, wenn im Vertrauen auf die betreffende Äußerung bzw. Veröffentlichung für die Verwirklichung des die Abgabepflicht auslösenden Sachverhaltes bedeutsame Maßnahmen gesetzt wurden.“ Das betrifft die Einhebung (Nachsicht) und nur *Amtliche Veröffentlichungen*; ob eine Richtlinie (EStR ohne Kennzeichnung) darunter fällt, ist **ungeprüft** (Findok-Hilfe: nur Erlässe „mit besonderem Vertrauensschutz“ erhalten die Kennzeichnung).
5. **Änderung durch Wartungserlass.** Belegt nur die Mechanik: Die Findok führt Fassungen mit Gültigkeitszeitraum, frühere Fassungen bleiben abrufbar, der Wartungserlass „tritt in der Regel sofort außer Kraft“ und ist in der neuen Fassung aufgegangen. **Ungeprüft:** ab welchem Zeitraum die Verwaltung die neue Fassung anwendet (die EStR-Einleitung sagt nur: generell ab Veranlagung 2000, bei offenen Fällen „soweit nicht … andere Erlässe … günstigere Regelungen vorsehen“); ob Vertrauen in eine frühere Fassung geschützt ist (nach den Rechtssätzen oben im Regelfall nicht). Das „Datum der Fassung“ der Richtlinie ist **nicht** das Datum, ab dem ihr Inhalt für einen Sachverhalt gilt; das Modell darf es nie als Anwendungszeitraum lesen.

**Formulierung für die Seite „Richtlinien“ (Vorschlag):** „Richtlinien und Erlässe sind Auslegungsbehelfe der Verwaltung. Sie binden die Gerichte nicht und begründen keine Rechte oder Pflichten über das Gesetz hinaus (so die Richtlinien selbst). Sie zeigen, wie die Finanzverwaltung ein Gesetz anwendet; deshalb steht hier, was sie sagen, immer getrennt von dem, was das Gesetz sagt. Unter bestimmten Voraussetzungen kann auf eine Äußerung der Verwaltung vertraut werden (Auskunftsbescheid, Amtliche Veröffentlichung); für Richtlinien allgemein gilt das nach der Rechtsprechung des VwGH nicht in gleicher Weise.“

## 4. Bestand im Repo

* **Wer zitiert Richtlinien heute:** Acht Dateien nennen EStR, InvFR oder Erlässe des BMF mit Randzahl: `EStG/Wertpapiere.lean` (EStR Rz 6103e, 6225a, InvFR Rz 149 und 154), `EStG/GeerbteWohnung.lean` (Rz 6639, 6644 und weitere), `EStG/WegzugBetrieb.lean` (Rz 2518b), `EStG/WegzugFolgen.lean`, `EStG/Sonderausgaben.lean` (Wartungserlass 2021, PDF-Link), `EStG/Verlustausgleich.lean` (Wartungserlass 2025, Rz 6231 ff), `EStG/Unentgeltlich.lean`, `Faelle/Wertpapierdepot.lean`. Dazu: `TabStG/Steuer.lean` (Kundmachung und Information aus der Findok mit GZ), `BWAG/Abgabe.lean` (UFS-Entscheidung). Grundlage: `Grundlagen/Auslegungsquellen.lean` (`Auslegungsart.richtlinie`, `Quelle`, `Stuetze.auslegung`, `Annahme.gruendung`, `ausgewiesen`: markiert Annahmen, die **nur** auf einer Auslegungsquelle stehen).
* **Wie sie zitieren:** Prosa im Kopf, z. B. in `Wertpapiere.lean` (Zeile 80 ff): „**Verwaltungspraxis (Richtlinie, bindet keine Gerichte):** EStR 2000 Rz 6103e (eingefügt durch den EStR-Wartungserlass 2013, BMF-010203/0252-VI/6/2013 vom 5. Juni 2013, Findok; in den Wartungserlässen 2018 und 2024 bis 2026 nicht geändert): „Werden einzelne, sukzessiv erworbene Wertpapiere …““, dazu der Docstring von `fifoAusAltbestand` („EStR 2000 Rz 6103e (Richtlinie, keine Rechtsnorm)“) und im Befund „gestützt nur auf eine Auslegungsquelle (Richtlinie ohne Rang, siehe `Grundlagen.Auslegungsquellen`)“. `GeerbteWohnung.lean` (Zeile 68 ff): „Im Original gelesen (Findok, EStR 2000, Richtlinie des BMF vom 6. 5. 2021, GZ 2021-0.103.726; Abschnitt 22.4.3.1.4 und 22.4.3.1.7, Abruf 9. 12. 2026)“ mit wörtlichen Zitaten zu Rz 6639 und 6644 und Folgerung für `Lesart.nurErbe`.
* **Abrufdatum / `stand.json`-Muster:** Ein Abrufdatum steht nur in der Prosa einzelner Köpfe (GeerbteWohnung „Abruf 9. 12. 2026“; sonst „Findok“ ohne Datum, Fassungsangaben uneinheitlich: Wartungserlass-GZ, „Ausgabe vom 19. Juli 2018“). **Ein maschinenlesbares Muster gibt es nicht.** `stand.json` kennt `normen` (je `kurz`, `gesetzesnummer`, `art`, `nummer`, `dokumentnummer`, `dateien`, ggf. `bekannt`/`historisch`/`notiz`), `judikatur` (je `norm`, `gericht`, `dateien`, `gesichtet`) und `abdeckung`; oben `stand` und `geprueft` (heute beide 2026-12-09), `offen`. `tools/ris.py stand` liest nur diese Schlüssel (`cfg.get("normen")`, `"judikatur"`, `"abdeckung"`); ein neuer Schlüssel `richtlinien` wäre für `ris.py` unsichtbar, aber `integrieren.py` schreibt die Datei mit `json.dumps` zurück und würde ihn erhalten. Ich empfehle trotzdem ein **eigenes Register** (Abschnitt 5), weil die Prüfung eine andere (Hash statt Fassungsvergleich) ist und die Gruppen getrennt wachsen.
* **`verify/check_sources.sh`:** Prüft (Python-Block 1) jede Datei auf Import in `AustrianLawLean.lean`, jede in einer Lean-Datei vorkommende `NOR…`/`L??…`-Nummer gegen `stand.json` (sonst „zitierte Fassung … fehlt in stand.json“), verbotene Befehle, Literatur-/Praxisfall-Importe, `steuern.json` und `kernlogik.py`. Offline; die Ratchet-Technik (`verify/bool_defaults.json`) ist das Vorbild für „Bestand darf nur sinken“.
* **`tools/ris.py`** (938 Zeilen, Standardbibliothek, `urllib`, fester User-Agent `austrian-law-lean/0.1 (+…)`, Zähler `_ABFRAGEN`, keine eigene Pause; Unterbefehle Bestimmung, `gesetz`, `judikatur`, `stand`, `aenderungen`; Ausgabe mit „Quelle: RIS … CC BY 4.0, Fassung vom …“). **`tools/zitate.py`** (90 Zeilen): sammelt `NOR…`/`L??…` aus einer Lean-Datei, holt die Texte (Cache `.ris-cache/`, gitignoriert, 0,3 s Pause), normalisiert (Silbentrennung, Anführungszeichen, „Abs.“) und sucht jedes „…“-Zitat über 25 Zeichen; **Fehlalarm bei Richtlinienzitaten**, weil kein Dokument gefunden wird (die Notizen in AGENTS.md nennen das für Urteile ebenso). Das ist die Stelle, an der die Richtlinienprüfung ansetzen kann (gleiche Normalisierung).
* **Webseite:** `site/build.py` (1684 Zeilen): `SEITEN` (Quelle, Ausgabe, Navigationsname) für die Oberseiten; Unterseiten werden von Funktionen wie `fehler_seiten()` aus Dateien mit Kopf zwischen `---` erzeugt (`site/fehler/<name>.md`, Kopf `titel`, `bestimmung`, `art`, `issue`, `modul`, `kurz`, Prüfung auf Pflichtfelder und auf die Existenz des Moduls) und über Platzhalter (`<!-- FEHLER -->`) in die Oberseite (`site/fehler.md`) als Karten gesetzt; `MIT_INHALTSVERZEICHNIS` bestimmt Seiten mit Inhaltsverzeichnis; `verify/check_links.sh` löst jeden `Name` in Code-Schrift gegen die API auf.

## 5. Konzept (Empfehlung, kein Code)

Leitgedanke: **Gesetz bleibt Grundlage; die Richtlinie steht daneben, gekennzeichnet, datiert und auf Hash gesichert.** Alles so allgemein, dass „Gruppe“ (Herausgeber und Quelle) ein Feld ist, nicht ein Programmteil.

### 5a. Datenmodell einer Richtlinienstelle (Register)

Ort: `quellen/richtlinien/<gruppe>.json` (eine Datei je Gruppe, im Repo; Gruppen in `quellen/richtlinien/gruppen.json`). Rohdownloads (ZIP, JSON) nur im gitignorierten `.richtlinien-cache/`. Nie Geheimnisse, nie private Daten.

`quellen/richtlinien/gruppen.json` (Beispiel):
```json
[{"id": "bmf-findok", "name": "BMF-Richtlinien (Findok)", "herausgeber": "Bundesministerium für Finanzen",
  "quelle": "https://findok.bmf.gv.at/", "adapter": "findok", "seite": "richtlinien/bmf.html",
  "lizenz": "CC BY 4.0", "namensnennung": "Quelle: Bundesministerium für Finanzen, Findok. Lizenz: CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/deed.de). Änderungen vorgenommen.",
  "lizenz_beleg": "https://findok.bmf.gv.at/findok/hilfe/EFSZ/BMF/FINDOK-INT-2/BENUTZERUNTERST-TZUNG/Dokumentendownload.html"}]
```

`quellen/richtlinien/bmf-findok.json` (eine Stelle):
```json
{"id": "bmf-findok/estr-2000/rz-6103e",
 "gruppe": "bmf-findok", "art": "richtlinie",
 "richtlinie": "EStR 2000", "titel": "Einkommensteuerrichtlinien 2000",
 "stelle": {"rz": "6103e", "kapitel": "20.1.1.3 Abgrenzung Alt- und Neuvermögen"},
 "fassung": {"nr": 24, "gilt_ab": "2026-04-21", "gz": "2026-0.265.879", "in_findok_seit": "2026-04-27"},
 "kapitelfassung": {"gilt_ab": "2025-05-08", "korrektur": null},
 "kennung": {"konseh": "84151ffc-ddf3-43d5-8f8a-85a18102226f", "segment": "d8dd19e6-b85f-4cdb-9dac-0ce795ef9fc9"},
 "url": "https://findok.bmf.gv.at/findok?segmentId=d8dd19e6-b85f-4cdb-9dac-0ce795ef9fc9#RZ_6103e",
 "abgerufen": "2026-12-12", "abgerufen_ueber": "json",
 "hash": "sha256:…", "hash_art": "rz-text-v1",
 "wortlaut": "Werden einzelne, sukzessiv erworbene Wertpapiere verkauft, ist … (FIFO-Verfahren). Kann der Steuerpflichtige …",
 "wortlaut_vollstaendig": true,
 "status": "gilt",
 "dateien": ["AustrianLawLean/EStG/Wertpapiere.lean"]}
```
Erläuterungen:
* **`ueberholt`** (optional) kennzeichnet eine Stelle, die dem geltenden Gesetz nachhinkt: `art` ist `wert` (nur Satz, Betrag oder Frist veraltet) oder `regel` (die Regel selbst wurde geändert), dazu `norm`, `hinweis` (beide Wortlaute kurz) und `geprueft` (Datum des Vergleichs am RIS). Das Gesetz bleibt die Grundlage; das Feld ist ein Hinweis, keine Spannung im Sinn von AGENTS.md 8. Die Webseite zeigt „(überholt)“ hinter der Randzahl; das Gate prüft nur die Form.
* **`abgerufen`** ist Pflicht (Haralds Vorgabe); `fassung` und `kapitelfassung` halten den Stand laut Dokument fest (nicht verwechseln: Die Fassung ist die der Richtlinie, die Kapitelfassung die, in der das Kapitel zuletzt neu aufgelegt wurde).
* **`hash`**: SHA-256 des normalisierten Randzahl-Textes (`hash_art` versioniert die Normalisierung): HTML-Tags und `<span class="deleted">…</span>` entfernen, Entities auflösen, Unicode NFC, Leerraum zu einem Leerzeichen, Zeichen für Silbentrennung wie in `zitate.py`, **Linkparameter wie `gueltig=20230331` ausnehmen** (ändern sich mit der Fassung, nicht mit dem Inhalt). Der Text wird bei Randzahlen am Anker `RZ_<nr>` bis zur nächsten Randzahl oder Überschrift geschnitten (so wird der Hash je Rz stabil, auch wenn das Kapitel neu aufgelegt wird, siehe 2518b).
* **`wortlaut`**: die zitierte Randzahl im Wortlaut (CC BY, mit Hinweis auf Kürzung); `zitate.py` prüft Anführungen im Lean-Kopf gegen diesen Text. Bei sehr langen Randzahlen genügt `wortlaut_ausschnitte` (Liste) und der Hash über die ganze Rz.
* **`status`**: `gilt`, `fassung_neuer` (Findok hat neuere Fassung, Rz-Text unverändert), `geaendert` (Hash weicht ab), `entfallen` (Rz fehlt), `unlesbar` (Abruf scheiterte).
* **Erlässe, Informationen, Amtliche Veröffentlichungen:** gleiches Format mit `art` (`erlass`, `information`, `amtliche_veroeffentlichung`, `wartungserlass`), Kennung `gz` und `dokument` statt `konseh`/`rz`; `stelle` leer oder mit Abschnitt/Seite; zusätzlich `av_nr` („BMF AV-Nr.“) und der Hinweis aus der Findok, ob besonderer Vertrauensschutz gekennzeichnet ist (Rechtsstatus 3.4).
* **Weitere Gruppen** (BMJ, andere Ministerien, später): gleiche Felder, `gruppe` und `adapter` ändern sich; Felder, die es dort nicht gibt (`kennung.konseh`), bleiben leer. Welche Quellen es bei BMJ gibt, ist nicht geprüft (AGENTS.md Abschnitt 4 Punkt 7 nennt „BMJ-Richtlinien“ im RIS; ich habe das nicht nachgesehen).

### 5b. Werkzeug

Allgemein `tools/richtlinien.py` (Unterbefehle, Register, Hash, Bericht) und je Gruppe ein Adapter (`tools/richtlinien_findok.py`) mit vier Funktionen: `verzeichnis()` (Richtlinien und Fassungen), `hole(richtlinie, rz, fassung)` (Text und Metadaten einer Stelle), `fassungen(richtlinie)` (Liste mit Gültigkeitszeitraum) und `normalisiere(roh)`. Eine neue Gruppe ist ein neuer Adapter plus ein Eintrag in `gruppen.json`. (Der Auftrag nannte `tools/findok.py` analog `ris.py`; die Aufteilung in Kern und Adapter kostet kaum mehr und erfüllt die Zusatzforderung.)

* `python3 tools/richtlinien.py verzeichnis [--gruppe bmf-findok]`: Richtlinien und Fassungen (eine Anfrage, 0,9 MB).
* `python3 tools/richtlinien.py rz "EStR 2000" 6103e [--fassung 2026-04-21] [--speichern]`: löst Kürzel (`abkz`) und Randzahl auf (Inhaltsverzeichnis → Kapitel → Randzahl), zeigt Wortlaut, Fassung, Kapitelfassung, Hash und die Link-Vorschläge; mit `--speichern` neuer oder aktualisierter Registereintrag mit Abrufdatum heute. Ausgabe wie bei `ris.py`: Quellenzeile („Quelle: Bundesministerium für Finanzen, Findok, CC BY 4.0, abgerufen am …, Fassung ab …“).
* `python3 tools/richtlinien.py pruefen [--gruppe …] [--richtlinie "EStR 2000"] [--xml]`: (1) Fassungsliste vergleichen (neue Fassung seit dem Abruf?); (2) jede Stelle erneut abrufen, Hash vergleichen, Meldungen `unverändert (neue Fassung ab …)`, `GEÄNDERT`, `ENTFALLEN`, mit einem Zeilen-Diff des Wortlauts; Exit 1 bei Änderung. Gruppiert je Kapitel (ein Abruf deckt alle Stellen des Kapitels). Mit `--speichern` wird `abgerufen` und der Status gesetzt (nie der Hash automatisch überschrieben, sondern erst nach einer Entscheidung: `--uebernehmen id`).
* **Rate-Limit:** Pause 3 s je Anfrage, fester `User-Agent` wie `ris.py`, Zähler und Obergrenze je Lauf (z. B. 40), Cache in `.richtlinien-cache/` (Fassung als Teil des Schlüssels; JSON-Kapitel nie zweimal am selben Tag), kein Parallelabruf, `If-Modified-Since` beim ZIP (der Server liefert `Last-Modified`, `ETag`). Aufrufregel wie bei `ris.py stand`: höchstens einmal pro Sitzung, nie im Gate.
* **`--xml`:** statt der JSON-Schnittstelle das offizielle ZIP laden (13 MB EStR) und daraus alle Fassungen und `korrdat` lesen; Pflicht für die **Bestandsaufnahme** (Paket R1) und als Gegenprobe, weil der Weg dokumentiert ist. Der XML-Weg liefert zusätzlich `korrdat`, das als Warnzeichen ins Register kommt.
* **Tests:** `verify/test_richtlinien.py` wie `test_ris.py`, ohne Netz, mit zwei kleinen Fixtures (ein Kapitel-HTML mit `deleted`-Spans und Linkparametern, ein Mini-XML): Normalisierung, Rz-Schnitt, Hash-Stabilität, Drift-Meldung.

### 5c. Erweiterung von `verify/check_sources.sh` (offline)

Neue Prüfung (ein weiterer Python-Block, wie die `NOR`-Prüfung):
1. **Zitat im Kopf ↔ Register:** Jede Fundstelle nach dem Muster `<Kürzel> Rz <Nr>` in einer Lean-Datei (Kürzelliste aus dem Register: EStR 2000, UStR 2000, KStR 2013, LStR 2002, VPR 2021, UmgrStR 2002, InvFR 2018, …) muss als Eintrag mit dieser Datei in `dateien` im Register stehen (sonst „zitierte Richtlinienstelle … fehlt in quellen/richtlinien/…“). Für Erlässe: `GZ`-Muster oder `BMF AV-Nr. <n>/<jahr>`.
2. **Pflichtfelder:** `abgerufen` (ISO-Datum, nicht in der Zukunft), `fassung.gilt_ab`, `hash`, `url` mit Host `findok.bmf.gv.at` (bzw. dem Host der Gruppe), `wortlaut` oder `wortlaut_ausschnitte`, `status`, `dateien` (jede existiert), Gruppe in `gruppen.json`.
3. **Alter:** Warnung (kein Fehler), wenn `abgerufen` älter als 180 Tage ist; Fehler bei `status = geaendert` oder `entfallen`, bis die Stelle bearbeitet ist.
4. **Zitate wörtlich:** `tools/zitate.py` erkennt die Register-Ids der Datei und prüft „…“-Zitate auch gegen deren `wortlaut` (heute Fehlalarm).
5. **Ratchet für den Bestand:** Die acht Dateien oben zitieren Richtlinien ohne Registereintrag. Wie bei `verify/bool_defaults.json` steht der ungeregistrierte Bestand in `verify/richtlinien_bestand.json` (Datei, Anzahl); er darf nur sinken, neue Dateien dürfen keine ungeregistrierte Fundstelle haben. Dadurch bricht das Gate nicht am ersten Tag.
Das Gate bleibt ohne Netz; nur `richtlinien.py pruefen` geht ins Netz.

### 5d. Kennzeichnung im Modell

* **Eigene Ebene, nie als Gesetz:** In Lean ein kleines Grundlagenmodul `Grundlagen/Richtlinie.lean` (oder Erweiterung von `Auslegungsquellen`): eine `Stelle` (Register-Id, Abrufdatum, Fassung; die Zahlen kommen aus dem Register, das Gate gleicht sie ab) und ein Ergebnis-Paar
  `Beurteilung α := { nachGesetz : α, nachRichtlinie : Option α, verhaeltnis : Verhaeltnis }` mit `Verhaeltnis := deckt | ergaenzt | enger | weiter | weichtAb | offen`; `nachRichtlinie = none`, wenn die Richtlinie den Fall nicht regelt (**nie** still als „wie das Gesetz“). Bei Unsicherheit, ob die Richtlinie auf den Fall passt, `offen` (AGENTS.md 3.2: eine Wertung ist `ja/nein/offen`, nie `Bool`).
* **Verwaltungspraxis als Lesart:** Folgt eine Richtlinie einer der zulässigen Lesarten des Gesetzes, ist sie eine **benannte Lesart** (`Lesart.verwaltungspraxis`), nicht die Voreinstellung; weicht sie vom Gesetz ab, steht ein Eintrag `## Spannungen` mit neuem `**Art:** Verwaltungspraxis` und neuem Feld `**Richtlinie:** EStR 2000 Rz … (Findok, Fassung ab …, abgerufen am …): „…“`. Das erweitert das Format in AGENTS.md Punkt 8 um einen Wert und ein Feld (nur mit Haralds Freigabe).
* **`Annahme.gruendung` weiterverwenden:** Eine Modellannahme, die nur auf einer Richtlinie steht (z. B. FIFO bei Alt- und Neubestand), bekommt `Stuetze.auslegung .richtlinie`; `ausgewiesen` listet sie dann auf der Seite „Richtlinien“ unter „Annahmen, die nur auf Verwaltungspraxis beruhen“.
* **Beispiel EStG-Modul (Skizze, ungebaut):** `EStG/GeerbteWohnung.lean`. Heute: `Lesart.erblasserZaehlt` (A) und `Lesart.nurErbe` (B); die EStR (Rz 6639, 6644) folgen B und sind „sogar enger“ (lit a greife beim Erben nie). Skizze:
  ```lean
  /-- EStR 2000 Rz 6639, 6644 (Findok, Fassung ab 21. 4. 2026, abgerufen 12. 12. 2026; Register-Id bmf-findok/estr-2000/rz-6639). -/
  def nachRichtlinie (s : Sachverhalt) : Option Ergebnis := …     -- Hauptwohnsitzbefreiung nur beim Veräußerer selbst
  def beurteileMitPraxis (l : Lesart) (s : Sachverhalt) : Beurteilung Ergebnis :=
    { nachGesetz := beurteile l s, nachRichtlinie := nachRichtlinie s,
      verhaeltnis := if nachRichtlinie s = none then .offen else … }
  /-- Die Richtlinie befreit nie mehr als Lesart B (ist enger oder gleich). -/
  theorem richtlinie_nicht_weiter_als_lesart_b (s) : nachRichtlinie s = some .befreit → beurteile .nurErbe s = .befreit
  ```
  plus ein Beispiel, an dem Gesetz (B) befreit und die Richtlinie nicht, und ein Spannungs-Eintrag. Ergebnisausgabe: „nach Gesetz (Lesart B): befreit; nach EStR Rz 6639/6644: nicht befreit; Richtlinie enger“. `Wertpapiere.lean` (FIFO, `fifoAusAltbestand`) bleibt als *Voreinstellung*, aber mit `Stuetze.auslegung .richtlinie` und Registereintrag, `WegzugBetrieb.lean` (Rz 2518b, deckt den Wortlaut von lit c) als `Verhaeltnis.deckt`.

### 5e. Webseite „Richtlinien“ (Haralds Vorgabe)

* **Oberseite:** `site/richtlinien/index.md` → `richtlinien.html`, Eintrag „Richtlinien“ in `SEITEN`. Inhalt: Rechtsstatus (Text aus Abschnitt 3 mit Belegen), wie das Projekt Richtlinien kennzeichnet („nach Gesetz / nach Richtlinie“), Hinweis auf Abrufdatum und Hash, Tabelle der **Gruppen** (aus `gruppen.json`: Name, Herausgeber, Lizenz, Zahl der Stellen, jüngster Abruf, Anzahl mit Status `geaendert`), „Annahmen, die nur auf Verwaltungspraxis beruhen“ (aus `ausgewiesen`), Haftungs- und Lizenzhinweis mit der **Namensnennung der Findok**.
* **Gruppenseiten:** je Gruppe eine Unterseite `site/richtlinien/<gruppe>.md` (Text von Hand: Quelle, Aufbau der Quelle, Lizenzbedingungen, was die Gruppe enthält; für die erste Gruppe `bmf.md` → `richtlinien/bmf.html`) mit dem Platzhalter `<!-- RICHTLINIEN bmf-findok -->`, den `build.py` aus dem Register ausfüllt (Tabelle der **verwendeten Stellen**: Richtlinie, Rz, Fassung, Abrufdatum, Hash gekürzt, Status, Link in die Findok, Link auf die Module). Eine neue Gruppe: ein Eintrag in `gruppen.json` und eine Textdatei, **kein Umbau** (die Gruppenliste liest `build.py` aus `gruppen.json`).
* **Unterseiten je Richtlinie** (optional, nach dem Muster `fehler_seiten()`): `richtlinien/bmf-estr-2000.html` mit allen verwendeten Rz derselben Richtlinie, Wortlaut (CC BY, mit Änderungshinweis), Fassungsliste aus dem Register und den Modulen, die sie verwenden. Kopf-Felder analog `site/fehler/*.md`: `titel`, `gruppe`, `richtlinie`, `kurz`.
* **Prüfung im Bau:** Fehler, wenn ein Modul eine Register-Id nennt, die es nicht gibt, oder ein Registereintrag auf eine nicht existierende Datei zeigt (wie `fehler_laden`).
* Die Seite zeigt den **Hash-Status** ehrlich: grün/„unverändert seit Abruf am …“, „neuere Fassung, Stelle unverändert“, „geändert, Prüfung offen“, „nicht erneut geprüft seit …“. Der Status stammt aus dem letzten Lauf von `pruefen`; ohne Lauf steht „seit … nicht geprüft“ (nie ein stilles „aktuell“).

### 5f. Aufwand und Paketplan

Reihenfolge nach dem Grundsatz „ein Paket pro Sitzung“. Aufwand in Sitzungen eines Agenten (Opus oder Sonnet mit Review).

| Paket | Inhalt | Aufwand |
|---|---|---|
| **R0** (Klärung, Harald, parallel) | Anfrage an das BMF: Dürfen wir die JSON-Schnittstelle der Findok für Einzelabfragen nutzen, oder soll es das XML-Paket sein? Bestätigung CC BY 4.0 (gegen CC0 auf data.gv.at und Impressum). Ergebnis in den Bericht. | klein |
| **R1: Werkzeug und Quellenformat** | `quellen/richtlinien/gruppen.json`, Registerformat, `tools/richtlinien.py` mit Findok-Adapter (`verzeichnis`, `rz`, `pruefen`, `--xml`), Tests (`verify/test_richtlinien.py`), Erweiterung `check_sources.sh` samt Ratchet-Datei, Regeltext in AGENTS.md (3.2/7: Abrufdatum und Register; 8: `Art: Verwaltungspraxis`) und `PAKET.md`. **Bestandsaufnahme:** alle Richtlinienstellen der acht Dateien neu abrufen, Zitate gegen den Text prüfen (`CORRECTIONS.md`, falls ein Zitat abweicht), ins Register eintragen, Ratchet auf 0. | 1 bis 2 Sitzungen |
| **R2: Webseite „Richtlinien“** | `site/richtlinien/index.md`, `bmf.md`, Platzhalter und Erzeugung in `site/build.py`, Gruppenliste, Kartenseiten je Richtlinie, Navigation, `check_links.sh`, README-Hinweis, Namensnennung. Texte zum Rechtsstatus (Abschnitt 3). | 1 Sitzung |
| **R3: Erste Anwendung** | `Grundlagen/Richtlinie.lean` (`Stelle`, `Beurteilung`, `Verhaeltnis`), dann `EStG/GeerbteWohnung`, `EStG/Wertpapiere` (FIFO und InvFR), `EStG/WegzugBetrieb`; je Modul „nach Gesetz / nach Richtlinie“, Satz zum Verhältnis, Spannung, Fragen, Review nach `semantische-pruefung`. | 1 bis 2 Sitzungen |
| **R4 (später)** | Weitere Richtlinien (zuerst die, die Module schon nennen: UStR, LStR, KStR), Erlässe und Informationen mit Geschäftszahl, Meldung neuer Fassungen und Wartungserlässe in der Routine (`pruefen` neben `ris.py stand`), weitere Gruppen (BMJ u. a.). | je Gruppe 1 Sitzung |

Nach R3: **Fragen und Praxisfälle zur Verwaltungspraxis** (Haralds Wunsch 13. 12. 2026), je Frage „nach Gesetz / nach Richtlinie“ und wo beides auseinanderläuft: Geerbte Wohnung (Hauptwohnsitzbefreiung), Wertpapiere (FIFO, Alt- und Neubestand), Wegzug mit Betrieb; weitere Fälle mit den Richtlinien, die R4 aufnimmt.

Reihenfolge: **R0 → R1 → R2 → R3**. Die Seite aus R2 hat dank der Bestandsaufnahme in R1 schon Inhalt (rund zehn Stellen), und R3 kann sich auf die Seite stützen. Wer das Modell zuerst erproben will, kann R3 vor R2 ziehen; das Register aus R1 genügt dafür.

**Risiken:**
1. Die JSON-Schnittstelle ist nicht dokumentiert und kann ohne Vorwarnung wegfallen; Gegenmittel: XML-Weg im Werkzeug, Register hält den Wortlaut selbst, Bau der Seite braucht kein Netz.
2. Lizenzwidersprüche (CC BY / CC0 / Urheberrechtsvorbehalt): vor Veröffentlichung R0, bis dahin nur Auszüge, die bei Zitierrecht und § 7 UrhG ohnehin tragen; Namensnennung sofort.
3. Falsche Hash-Alarme durch Formatänderungen; Gegenmittel: Normalisierung versionieren, Diff statt bloßem Alarm, `--uebernehmen` nur nach Prüfung.
4. Leser verstehen Richtlinien als Recht: Gegenmittel: Rechtsstatus auf jeder Seite der Gruppe, Ergebnisspalte „nach Gesetz / nach Richtlinie“, nie „gilt“, nur „sagt“. Die Richtlinie selbst verlangt, in Bescheiden nicht auf sie zu verweisen (EStR 2000, Einleitung).
5. Fassungsdatum wird als Anwendungsdatum missverstanden (Abschnitt 3.5); Gegenmittel: Feld heißt `gilt_ab` (Fassung), nie `anwendbar_ab`.
6. Last auf der Findok (0,6 MB je Kapitel): Pause, Obergrenze, Cache, höchstens einmal pro Sitzung.
7. Rz-Nummern ändern sich (Streichung, Neufassung, Verschiebung): Status `entfallen` und Fehler im Gate, Bearbeitung von Hand.
8. Bestand: die Bestandsaufnahme zeigt vielleicht, dass bestehende Zitate (z. B. „nicht geändert in den Wartungserlässen 2024 bis 2026“) nicht mehr stimmen. Stichprobe in diesem Bericht: Rz 6103e, 6639, 6644 und 2518b stimmen im Wortlaut mit dem XML-Paket vom 12. 12. 2026 überein (Zitate dort gefunden, Rz 2518b in allen acht Fassungen gleich).

## 6. Offene Fragen an Harald

1. **Lizenz und Schnittstelle:** Darf ich das BMF (Findok-Team, im data.gv.at-Eintrag als Kontaktstelle genannt) fragen, ob (a) die JSON-Schnittstelle der Webseite für gelegentliche Einzelabfragen in Ordnung ist und (b) CC BY 4.0 für Richtlinien gilt, obwohl data.gv.at CC0 nennt? Oder lieber ohne Rückfrage nur das XML-Paket und die dokumentierten Links verwenden?
2. **Umfang des Textes:** Nur Auszüge (die zitierte Randzahl) im Register und auf der Seite, oder ganze Kapitel? Ich empfehle: nur die verwendeten Randzahlen (Register) und auf der Seite ebenfalls nur diese.
3. **Welche Richtlinien zuerst?** Vorschlag: EStR 2000 (dort liegt der Bestand), InvFR 2018, dann UStR 2000 und LStR 2002; KStR 2013 und UmgrStR 2002 nach Bedarf der Module. Erlässe und Informationen erst in R4.
4. **Spannungs-Format erweitern?** Neuer Wert `Verwaltungspraxis` bei `**Art:**` und Feld `**Richtlinie:**` (AGENTS.md Punkt 8 ändern)? Alternative: weiter als Prosa im Kopf.
5. **Name und Ort im Repo:** `quellen/richtlinien/` (neuer Ordner im Hauptverzeichnis) oder `verify/richtlinien/`? Und `tools/richtlinien.py` mit Adapter oder `tools/findok.py` wie im Auftrag?
6. **Gate:** Soll `check_sources.sh` bei einer Richtlinienfundstelle ohne Registereintrag sofort hart fehlschlagen (nach der Bestandsaufnahme) oder zunächst nur über den Ratchet?
7. **Zitat im Bescheid:** Die EStR sagen selbst, dass in Erledigungen nicht auf sie verwiesen werden soll. Das ist für uns unerheblich (wir sind keine Behörde), sollte aber auf der Seite stehen. Einverstanden?

## 7. Quellen und Abrufdaten (alle 12. 12. 2026)

| Quelle | Adresse |
|---|---|
| Findok (Anwendung, Skripte `main.500c69c003262860.js` zur Ermittlung der Schnittstellen) | `https://findok.bmf.gv.at/findok/` |
| `robots.txt` Findok / BMF | `https://findok.bmf.gv.at/findok/robots.txt` (kein Inhalt), `https://www.bmf.gv.at/robots.txt` |
| BMF: Findok-Seite, Impressum, Datenschutz, Sitemap | `https://www.bmf.gv.at/public/informationen/findok.html`, `…/public/impressum.html`, `…/public/datenschutz.html`, `https://www.bmf.gv.at/sitemap.xml` |
| Findok-Hilfe (Inhalt, Download, Dokumentenweitergabe, Richtlinienverzeichnis, Verlinkung, Bestandslisten, Versionsinfo, Amtliche Veröffentlichungen) | `https://findok.bmf.gv.at/findok/hilfe/EFSZ/BMF/FINDOK-INT-2/…` |
| JSON: Richtlinienverzeichnis, Inhaltsverzeichnis EStR, Kapitel | `…/findok/api/richtlinien/materieGruppe`, `…/api/richtlinien/quicklinks`, `…/api/volltext/abkz?abkz=estr 2000`, `…/api/volltext?segmentId=410af5af-…`, `…segmentId=d8dd19e6-…` |
| XML-Paket EStR 2000 | `https://findok.bmf.gv.at/findok/iwg/19/19973/19973.zip` (13 320 838 Byte; `Last-Modified` 11. 12. 2026) |
| data.gv.at | `https://data.gv.at/api/hub/search/search?q=findok` (Datensatz `0a05c52d-f896-4eaf-a475-b914ab29c33a`) |
| RIS (über `tools/ris.py`) | UrhG § 7 (`NOR12024408`), § 2 (`NOR12036601`), § 42f (`NOR40241393`); IWG 2022 § 2 (`NOR40246426`), § 3 (`NOR40246427`), § 5 (`NOR40246429`), § 7 (`NOR40246431`); BAO § 113 (`NOR12043886`), § 114 (`NOR40202626`), § 118 (`NOR40254848`); Unbilligkeits-VO BGBl. II 435/2005 § 3 (`NOR40216988`); OGH RS0076589, RS0076583, RS0116296, RS0076596; VwGH-Rechtssätze zu 2007/15/0253, 2005/15/0012, 99/15/0119, 97/15/0005 u. a. (Norm BAO § 114) |
| Repo | `AGENTS.md`, `stand.json`, `verify/check_sources.sh`, `tools/ris.py`, `tools/zitate.py`, `site/build.py`, `site/fehler/`, `AustrianLawLean/Grundlagen/Auslegungsquellen.lean`, die genannten EStG-Module |

**Nicht geprüft:** LStR, UStR, KStR und UmgrStR im Text (nur Verzeichnis); Erlässe und Informationen (Adressierung über `gz=`/`…/api/volltext/gz` nicht ausprobiert); `…/api/neueDokumente`; Inhalte der Findok-Seite „Barrierefreiheitserklärung“; weitere Paragraphen des IWG 2022; `§ 236 BAO` selbst; Zitatrecht für Bildmaterial; ob BMJ- und andere Richtlinien im RIS oder anderswo maschinenlesbar vorliegen.
