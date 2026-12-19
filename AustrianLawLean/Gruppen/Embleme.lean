import AustrianLawLean.Gruppen.Fundstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gruppe ‚Name, Abkürzung und Emblem internationaler Organisationen‘: Schema und Prüffunktionen

Gruppen kleiner Vorschriften formal erfassen (19. 12. 2026). Die Gruppe `embleme` (Seite „Kleine Vorschriften“, ‚Schutz von Namen und Emblemen internationaler Organisationen‘) besteht aus den **43 Kundmachungen** der Bundesminister im Bundesgesetzblatt II (BGBl. II Nr. 77/1998
bis 119/2012), die im RIS einen Kurztitel ‚Name, Abkürzung …‘ am Anfang tragen und nach dem Markenschutzgesetz 1970 kundmachen, dass der Name, die Abkürzung und das Emblem (oder Teile davon) einer internationalen Organisation von der Registrierung als Marke ausgeschlossen sind
(42 Kundmachungen nach § 4 Abs 1 Z 1 lit c, eine, BGBl. II Nr. 344/2005 ‚IEPI‘, nach § 6 Abs 2). Das Schema ist starr: je Kundmachung die Fundstelle, der Tag der Kundmachung (Ausgabetag des Stücks, nicht das Inkrafttreten im RIS), die kundmachende Stelle und das Ressort, mit dem Einvernehmen
besteht, der Eingang (Paragraph, Absatz, Ziffer, Litera), die Wirkung (Ausschluss von der Registrierung oder Anwendung des Verbots), die zuletzt geänderte Fassung des Markenschutzgesetzes laut Text, der Ort der Einsicht laut Text und die Gegenstände (Organisation wörtlich, Abkürzung in Klammern
wörtlich, Güter in der Reihenfolge des Wortlauts, Sprachen). Die Instanzen stehen in `AustrianLawLean/Gruppen/EmblemeDaten.lean` (erzeugt von `tools/gruppen_formal.py`, nicht von Hand geändert), die Sätze über die ganze Liste in `AustrianLawLean/Gruppen/EmblemePruefung.lean`. Diese Datei hat nur
Schema, Belege und Prüffunktionen, damit die Daten sie importieren können. Was ein Muster im Text nicht sicher trifft, ist `none` (nie geraten).

**Umfang der Gruppe (was sie enthält und was noch nicht):** Die Gruppe ist der **geltende Bestand des konsolidierten Bundesrechts mit dem Kurztitel ‚Name, Abkürzung …‘ am Anfang** (Typ K), nicht alle Kundmachungen zum Schutz von Namen und Emblemen. Im konsolidierten Bundesrecht beginnen **158** Kundmachungen (Typ K) mit Name, Namen, Abkürzung, Abkürzungen,
Emblem, Embleme, Fahne oder Flagge; **43** sind die Gruppe, **115** stehen außerhalb (ein Teil davon im Bundesgesetzblatt vor 1997, der Rest ab 1997 im Teil II; nicht einzeln aufgeteilt; Zählung der Umfangskarte, Stand 9. 12. 2026). Der Kurztitel im RIS ist uneinheitlich (1997 bis 2002 ‚Emblem, Bezeichnung, Abkürzung – X‘, ab 2004 ‚Name, Abkürzung und Emblem …‘, dazwischen ‚Emblem – X‘, ‚Name und Emblem …‘); dieselbe Rechtsgrundlage und derselbe
Satzbau gelten auch für die 115. Die Erweiterung der Regel (Schema um Siegel, Wappen, Staatsemblem) macht eine spätere Tranche. Die **außer Kraft getretene** Kundmachung BGBl. II Nr. 337/2005 (Name, Abkürzung und Emblem der Europäischen Zentralbank, ausgegeben am 18. 10. 2005) passt zur Regel, ist aber seit 1. 12. 2009 außer Kraft und deshalb nicht im Bestand und nicht in der Gruppe; sie ist der Vorgänger von BGBl. II Nr. 389/2009 (‚neues‘ Emblem).

**Was die Kundmachungen nicht enthalten** (nicht modelliert, in keinem Text der 43 Kundmachungen): die Mitteilung der Organisation durch das Internationale Büro (Art. 6ter Abs 3 lit b PVÜ) und ihr Datum, die Berufung auf die Pariser Verbandsübereinkunft,
die Beschreibung oder Abbildung des Emblems, die Sprachen (außer bei vier Kundmachungen) und die Abkürzung selbst (der Text sagt ‚die Abkürzung‘ und verweist auf das Markenregister). Diese Angaben sind **Eingaben ohne Voreinstellung** der Prüffunktionen (`Zeichen`), nie Daten.

Fassungen: RIS, Markenschutzgesetz 1970 (BGBl. Nr. 260/1970) § 4 in drei Fassungen `NOR12041053` (1. 1. 1996 bis 22. 7. 1999), `NOR12041054` (23. 7. 1999 bis 13. 1. 2019) und `NOR40209563` (ab 14. 1. 2019); § 6 in drei Fassungen `NOR12028526` (1. 8. 1977 bis 22. 7. 1999),
`NOR12041055` (23. 7. 1999 bis 31. 12. 2001) und `NOR40024986` (ab 1. 1. 2002); Bundesgesetzblatt 1996 (BGBl. Nr. 660/1996) § 2 in drei Fassungen `NOR12015589` (1. 1. 1997 bis 30. 1. 1998), `NOR12016978` (31. 1. 1998 bis 30. 6. 2001) und `NOR40018124` (1. 7. 2001 bis 31. 12. 2003) und § 4 `NOR12015591`;
Bundesgesetzblattgesetz 2004 (BGBl. I Nr. 100/2003) § 4 in sieben Fassungen von `NOR40045907` (1. 1. 2004 bis 31. 1. 2012) bis `NOR40263272` (ab 19. 7. 2024) und § 11 `NOR40045914`; Pariser Verbandsübereinkunft, Stockholmer Fassung (BGBl. Nr. 399/1973) Art. 6 ter im RIS als ‚Art. 6b‘ `NOR12029405`.
Die Fassungen stehen als erzeugte Daten in `EmblemeDaten.lean` (`rechtsgrundlagen`).

Zitate (Rechtsgrundlage):
* **§ 4 Abs 1 Z 1 lit c MSchG (Fassung `NOR12041054`, 23. 7. 1999 bis 13. 1. 2019):** „Von der Registrierung ausgeschlossen sind Zeichen, die 1. ausschließlich bestehen a) aus Staatswappen, aus Staatsfahnen oder anderen staatlichen Hoheitszeichen oder aus Wappen inländischer Gebietskörperschaften,“ und weiter „c) aus Zeichen internationaler Organisationen, denen ein Mitgliedsland des Pariser Verbandes zum Schutz des gewerblichen Eigentums als Mitglied angehört, sofern die Zeichen im Bundesgesetzblatt kundgemacht worden sind. Für die Kundmachung gilt § 6 Abs. 2 letzter Satz;“. Die erste Fassung (`NOR12041053`, bis 22. 7. 1999) hat lit c gleich. **Seit 14. 1. 2019** (`NOR40209563`) lautet lit c: „c) aus Zeichen internationaler Organisationen, denen ein Mitgliedsland des Pariser Verbandes zum Schutz des gewerblichen Eigentums als Mitglied angehört, sofern die Zeichen im Bundesgesetzblatt kundgemacht worden sind und ihre Eintragung als Marke geeignet ist, beim Publikum den Eindruck einer Verbindung zu der betreffenden Organisation hervorzurufen oder das Publikum über das Bestehen einer solchen Verbindung irrezuführen.“ Die Eignung zur Verbindung ist Voraussetzung der **Eintragung** des Zeichens, nicht des Alters der Kundmachung; die 43 Kundmachungen (1998 bis 2012) sind alle vor dieser Änderung ergangen, daran hängt die neue Voraussetzung nicht. Der Übergang ist in § 81c Abs 1 und § 77f MSchG geregelt (nächster Punkt); offen ist, **welcher Tag maßgeblich** ist (siehe dort).
* **Übergangsrecht: § 81c Abs 1 und § 77f Abs 1 und 2 MSchG (Fassungen `NOR40252866`, ab 20. 5. 2023, und `NOR40209601`, ab 14. 1. 2019):** § 81c Abs 1: „§§ 1, 2 Abs. 3, § 4 Abs. 1 Z 1 lit. c, § 4 Abs. 1 Z 6, 9 bis 12, … in der Fassung des Bundesgesetzes BGBl. I Nr. 91/2018 treten mit 14. Jänner 2019 in Kraft.“ § 77f Abs 1 Satz 1: „Auf vor dem Inkrafttreten des Bundesgesetzes BGBl. I Nr. 91/2018 eingereichte Anträge auf Löschung einer Marke gemäß §§ 30 bis 32 sowie 33 in Verbindung mit den §§ 1 oder 4 und gemäß §§ 33a bis 34 sind diese Bestimmungen in der vor dem Inkrafttreten des Bundesgesetzes BGBl. I Nr. 91/2018 geltenden Fassung weiter anzuwenden.“ § 77f Abs 2: „Wird nach dem Inkrafttreten des im Abs. 1 genannten Bundesgesetzes ein Antrag auf Löschung einer vorher registrierten Marke gemäß § 33 eingereicht, so kann dieser Antrag nur auf § 33 in Verbindung mit §§ 1 oder 4 in der nach dem Inkrafttreten des in Abs. 1 genannten Bundesgesetzes geltenden Fassung gestützt werden.“ Die neue Fassung von § 4 Abs 1 Z 1 lit c gilt also ab 14. 1. 2019, für vor diesem Tag eingereichte Löschungsanträge bleibt die alte Fassung, für Löschungsanträge gegen vorher registrierte Marken nach diesem Tag gilt die neue. Für **Anmeldungen**, die am 14. 1. 2019 noch nicht entschieden waren, nennen § 77f Abs 1 und 2 keine Regel (§ 77f Abs 4 zu Klagen und Anträgen: nicht geprüft). **Offene Rechtsfrage und Eingabe ohne Vorgabe:** welcher Tag `d` maßgeblich ist (Tag der Anmeldung, Tag der Entscheidung, Tag des Löschungsantrags); `ausgeschlossenNachLitC` nimmt `d` als Eingabe und wählt die Fassung von § 4 an diesem Tag.
* **§ 6 Abs 1 und 2 MSchG (Fassung `NOR12041055`, 23. 7. 1999 bis 31. 12. 2001; `NOR40024986` ab 1. 1. 2002 im Wortlaut gleich, Strafbetrag in Euro):** „(1) Es ist untersagt, im geschäftlichen Verkehr zur Kennzeichnung von Waren oder Dienstleistungen oder als Bestandteil von Waren- oder Dienstleistungskennzeichnungen unbefugt das Staatswappen, die Staatsfahne, ein anderes staatliches Hoheitszeichen oder das Wappen einer inländischen Gebietskörperschaft oder ohne Zustimmung der Berechtigten die im § 4 Abs. 1 Z 1 lit. c genannten Zeichen zu benutzen.“ und „(2) Auf ausländische staatliche Hoheitszeichen und amtliche Prüfungs- oder Gewährzeichen ist Abs. 1 nur anzuwenden, wenn eine zwischenstaatliche Vereinbarung oder Gegenseitigkeit besteht und wenn das ausländische Zeichen im Bundesgesetzblatt kundgemacht worden ist. Wird in die Kundmachung keine Darstellung der amtlichen Ausführungsform des Zeichens aufgenommen, so ist zu verlautbaren, wo eine solche Darstellung öffentlich zugänglich ist.“ Die Fassung bis 22. 7. 1999 (`NOR12028526`) sagt in Abs 1 ‚zu gebrauchen‘ statt ‚zu benutzen‘ und in Abs 2 gleich.
* **Art. 6 ter Abs 1 lit b und Abs 3 lit b PVÜ (Stockholmer Fassung, RIS ‚Art. 6b‘, `NOR12029405`):** „b) Die Bestimmungen unter Buchstabe a) sind ebenso auf die Wappen, Flaggen und anderen Kennzeichen, Sigel (Anm.: richtig: Siegel) oder Bezeichnungen der internationalen zwischenstaatlichen Organisationen anzuwenden, denen ein oder mehrere Verbandsländer angehören;“ und „b) Die Bestimmungen des Absatzes (1) Buchstabe b) sind nur auf die Wappen, Flaggen und anderen Kennzeichen, Sigel und Bezeichnungen der internationalen zwischenstaatlichen Organisationen anwendbar, die diese durch Vermittlung des Internationalen Büros den Verbandsländern mitgeteilt haben.“ Nach Abs 6 gelten die Bestimmungen für Kennzeichen der Organisationen „nur auf Marken anwendbar, die später als zwei Monate nach dem Eingang der in Absatz (3) vorgesehenen Notifikation eingetragen worden sind.“ Ob und wann die Organisationen der 43 Kundmachungen notifiziert haben, steht in **keiner** Kundmachung (Eingabe `Zeichen.mitgeteiltSeitZweiMonaten`). **Auslegung:** § 4 Abs 1 Z 1 lit c MSchG nennt als Voraussetzung nur die Kundmachung im Bundesgesetzblatt; die Mitteilung durch das Internationale Büro (Abs 3 lit b) und die Zwei-Monats-Frist (Abs 6, bezogen auf die **Eintragung** der Marke) stammen aus der Pariser Verbandsübereinkunft; ob sie innerstaatlich als weitere Voraussetzung gelten, sagt der Wortlaut von lit c nicht. Sie stehen deshalb nur in `ausgeschlossenNachLitCUndPvue`, nicht in `ausgeschlossenNachLitC`.
* **§ 2 Abs 3 des Bundesgesetzblattes 1996 (Fassung `NOR40018124`, 1. 7. 2001 bis 31. 12. 2003; Fassungen `NOR12015589` und `NOR12016978` im Wortlaut gleich):** „Ferner können auch sonstige Kundmachungen der Bundesregierung, der Bundesminister, des Präsidenten des Nationalrates, der Volksanwaltschaft und des Präsidenten des Rechnungshofes, sofern sie rechtsverbindlichen Inhalt haben oder ihre Verlautbarung im Bundesgesetzblatt in anderen Rechtsvorschriften angeordnet ist, im Bundesgesetzblatt II verlautbart werden.“
* **§ 4 Abs 2 BGBlG 2004 (Fassung `NOR40045907`, 1. 1. 2004 bis 31. 1. 2012; die Fassungen bis 30. 6. 2013 im Wortlaut gleich):** „Sonstige Kundmachungen der Bundesregierung oder der Bundesminister, des Präsidenten des Nationalrates, des Präsidenten des Rechnungshofes, des Präsidenten des Verwaltungsgerichtshofes, des Präsidenten des Verfassungsgerichtshofes und des Vorsitzenden der Volksanwaltschaft, können, soweit sie nicht im Bundesgesetzblatt III zu verlautbaren sind, im Bundesgesetzblatt II dann verlautbart werden, wenn sie verbindliche Kraft haben oder wenn ihre Verlautbarung im Bundesgesetzblatt in anderen Rechtsvorschriften angeordnet ist.“ Die Fassung ab 19. 7. 2024 (`NOR40263272`) gilt für diese Kundmachungen nicht mehr (die letzte reicht 2012) und ist nicht als Kette erfasst.
* **§ 4 Abs 1 des Bundesgesetzblattes 1996 (Fassung `NOR12015591`, 1. 1. 1997 bis 31. 12. 2003):** „Soweit den Verlautbarungen im Bundesgesetzblatt ihrem Inhalt nach rechtsverbindende Kraft zukommt, beginnt diese, wenn in ihnen oder verfassungsmäßig nicht anderes bestimmt ist, nach Ablauf des Tages der Kundmachung; als solcher gilt der Tag, an dem das Bundesgesetzblatt, das die Verlautbarung enthält, herausgegeben und versendet wird.“
* **§ 11 Abs 1 BGBlG 2004 (Fassung `NOR40045914`):** „Verlautbarungen im Bundesgesetzblatt mit verbindlichem Inhalt treten, soweit darin oder gesetzlich nicht ausdrücklich anderes bestimmt ist, mit Ablauf des Tages der Freigabe zur Abfrage in Kraft. Jede Nummer des Bundesgesetzblattes hat diesen Tag zu enthalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Art der Sätze: was ein `nein` bedeutet

* **Rechtssatz** (`nein` heißt: Verstoß gegen eine Norm, ein Kandidat, am Stück zu prüfen): Beginn der Rechtsverbindlichkeit nach dem Bundesgesetzblattgesetz der Zeit (`inkraftStimmt`), Teil II des Bundesgesetzblatts (`teilPasst`), der Eingang nennt die Vorschrift, die die Wirkung trägt, und sie gilt am Tag der
  Kundmachung (`grundlagePasst`) und die Kundmachung nennt, wo die Darstellung zugänglich ist, wenn sie selbst keine enthält (`einsichtVerlautbart`, Eingabe: ob das Stück eine Darstellung enthält).
* **Rechtsfolge mit Eingaben** (dreiwertig, **kein Verstoß-Satz**: `nein` heißt hier ‚**nicht nach § 4 Abs 1 Z 1 lit c ausgeschlossen**‘; andere Ausschlussgründe, etwa § 4 Abs 1 Z 7, bleiben unberührt): `ausgeschlossenNachLitC` (Wortlaut von lit c: Kundmachung im Bundesgesetzblatt in Kraft, ausschließlich aus einem von ihr genannten Gut, Mitgliedsland des Pariser Verbandes, seit 14. 1. 2019 Eignung zur Verbindung)
  und `ausgeschlossenNachLitCUndPvue` (**Auslegung:** zusätzlich die Mitteilung und die Zwei-Monats-Frist der Pariser Verbandsübereinkunft). `ja` heißt: alle genannten Bedingungen sind erfüllt (nach dem Wortlaut von lit c genügt das für den Ausschluss); `nein` heißt: eine notwendige Bedingung fehlt oder ist `nein`.
* **Hinweis** (`nein` heißt: auffällig, kein Verstoß): die Angabe ‚zuletzt geändert durch …‘ im Text nennt die jüngste Änderung des Markenschutzgesetzes vor dem Tag der Kundmachung (`zuletztGeaendertStimmt`), der Kurztitel nennt dieselben Güter wie der Wortlaut (`kurztitelPasst`) und der Langtitel dieselben Gegenstände (`langtitelPasst`),
  die Abkürzung wird im Text genannt (`abkuerzungGenannt`), die Abkürzung gehört in der Gruppe nur einer Organisation (`abkuerzungEindeutig`: dieselbe Abkürzung für verschiedene Organisationen ist **kein Verstoß**, aber auffällig), ein ‚neues‘ Emblem hat eine frühere Kundmachung derselben Organisation in der Gruppe (`neuesEmblemVorgaenger`).
* **Konsistenz des Bestands** (`nein` heißt: Datenfehler oder Lücke im RIS, **keine Rechtssätze**): Jahrgang gleich Jahr des Ausgabetags (`jahrgangPasst`), der Beleg des Ausgabetags passt zum Jahr (`belegPasst`), die Ausgabetage folgen der Nummernfolge (`ausgabeFolgtNummer`), die Fußnote ist älter (`fussnoteAelter`), die Bezeichnung des
  Ressorts wechselt nur in der Reihenfolge der Zeit (`ressortFolgt`), alle Angaben gelesen (`gelesen`), die Kette der Fassungen ist lückenlos (`aneinander`).
* **Ratschen** (keine Rechtssätze; sie halten den Stand der Daten fest und fallen mit jeder Änderung des Bestands): Zählsätze und die wörtlichen Angaben, die kein Satz prüft (Organisationen, Sprachen, Abkürzungen). Die Felder Kurztitel, Dokumentnummer und Gesetzesnummer einer Kundmachung prüft **kein** Satz auf ihren Inhalt (nur auf Doppelungen); sie fängt allein `python3 tools/gruppen_formal.py --pruefen` im Vergleich mit dem RIS.
* **Vergröberung:** Die Sprachen stehen am Gegenstand (der Organisation), nicht am einzelnen Gut; im Text gehören sie teils zu einem Gut (BGBl. II Nr. 194/1998: ‚das Emblem in Spanisch und Portugiesisch‘; BGBl. II Nr. 77/1998: ‚die Abkürzung (in Englisch, Französisch und Spanisch)‘).

`offen` heißt in dieser Datei zweierlei: ‚nicht gelesen‘ und ‚nicht anwendbar‘; bei den Gegenproben steht, was gemeint ist.

## Nicht modelliert

* Die Zuständigkeit des kundmachenden Bundesministers nach dem Bundesministeriengesetz 1986 und das Einvernehmen: die Ressortnamen stehen als Wortlaut (`stelle`, `einvernehmen`); geprüft wird nur ihre Reihenfolge in der Zeit.
* Ob die Organisation eine internationale Organisation im Sinn von § 4 Abs 1 Z 1 lit c ist, dass ein Mitgliedsland des Pariser Verbandes ihr angehört, und ob sie notifiziert hat: Eingaben (`Zeichen`).
* **Das Verbot der Benutzung (§ 6 Abs 1 MSchG)**: Es betrifft nach dem Wortlaut „die im § 4 Abs. 1 Z 1 lit. c genannten Zeichen“ (ohne Zustimmung der Berechtigten), gilt also für die 42 Kundmachungen nach lit c ohne weiteres; ob es verletzt ist, ist keine Frage dieser Gruppe. Für die Kundmachung nach § 6 Abs 2 (BGBl. II Nr. 344/2005, Ecuadorianisches Institut für geistiges Eigentum) kommt hinzu, dass § 6 Abs 2 für ausländische staatliche Hoheitszeichen **eine zwischenstaatliche Vereinbarung oder Gegenseitigkeit** verlangt; ob sie besteht, ist **nicht modelliert**. Die Kundmachung sagt nur, dass § 6 Abs 1 anzuwenden ist; ob das Zeichen als staatliches Hoheitszeichen auch nach § 4 Abs 1 Z 1 lit a ausgeschlossen ist, ist nicht geprüft.
* **Die Kundmachungen im Bundesgesetzblatt II, die dasselbe regeln, aber im RIS einen anderen Kurztitel tragen** (‚Emblem – …‘, ‚Name und Emblem …‘, ‚Wappen …‘, ‚Fahne …‘; dazu ‚Staatsembleme‘ anderer Staaten): Die Gruppe führt nur die 43 mit Kurztitel ‚Name, Abkürzung …‘ am Anfang. Der Bericht zählt die übrigen; sie gehören nicht zur Gruppe (siehe oben ‚Umfang der Gruppe‘).
* Berichtigungen und spätere Änderungen der Kundmachungen. **Das Außerkrafttreten** ist durch die Auswahl bedingt: Die Gruppe ist der geltende Bestand, deshalb kommt keine außer Kraft getretene Kundmachung vor; das ist kein Befund über die Kundmachungen (BGBl. II Nr. 337/2005 ist seit 1. 12. 2009 außer Kraft und deshalb nicht in der Gruppe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Schema der Kundmachungen zum Schutz von Namen und Emblemen internationaler Organisationen (§ 4 Abs 1 Z 1 lit c und § 6 Abs 2 MSchG 1970, Art. 6 ter PVÜ, § 2 BGBlG 1996, § 4 BGBlG 2004, § 4 und § 11 BGBlG) | `Kundmachung`, `ausgeschlossenNachLitC`, `inkraftStimmt`, `teilPasst`, `grundlagePasst`, `einsichtVerlautbart`, `zuletztGeaendertStimmt`

namespace AustrianLawLean.Gruppen.Embleme

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Gruppen

/-- Woher der Tag der Kundmachung stammt: ‚BGBl. authentisch‘ (`bgblAuth`, ab 2004) oder der Kopf des gedruckten Stücks im RIS (`bgblPdf`). -/
inductive Beleg where
  | bgblAuth
  | bgblPdf
  deriving DecidableEq, Repr

/-- Was die Kundmachung schützt, nach dem Wortlaut: der Name, die Abkürzung, das Emblem, die Fahne oder die Flagge. -/
inductive Gut where
  | name
  | abkuerzung
  | emblem
  | fahne
  | flagge
  deriving DecidableEq, Repr

/-- Die Wirkung nach dem Wortlaut: ‚von der Registrierung nach dem Markenschutzgesetz ausgeschlossen‘ (`ausschluss`, § 4 Abs 1 Z 1 lit c) oder ‚§ 6 Abs. 1 … findet Anwendung‘ (`verbot`, § 6 Abs 2). -/
inductive Wirkung where
  | ausschluss
  | verbot
  deriving DecidableEq, Repr

/-- Ein geschütztes Gut: die Art, ob der Text die Mehrzahl nennt (‚die Embleme‘, ‚die Abkürzungen‘), ob er es ‚neu‘ nennt (‚das neue Emblem‘). -/
structure Einzel where
  gut : Gut
  mehrere : Bool
  neu : Bool
  deriving DecidableEq, Repr

/-- Ein Gegenstand der Kundmachung: die Organisation (wörtlich, mit Beugung des Textes ohne Artikel), die Abkürzung, wo der Text sie in Klammern nennt, die Güter in der Reihenfolge des Wortlauts und die Sprachen (wo der Text sie nennt). -/
structure Gegenstand where
  organisation : String
  abkuerzung : Option String
  gueter : List Einzel
  sprachen : List String
  deriving DecidableEq, Repr

/-- Der Eingang einer Kundmachung nach dem Markenschutzgesetz 1970: Paragraph, Absatz, Ziffer und Litera (‚§ 4 Abs. 1 Z 1 lit. c‘ ist ⟨4, 1, some 1, some "c"⟩). -/
structure Eingang where
  paragraph : Nat
  absatz : Nat
  ziffer : Option Nat
  lit : Option String
  deriving DecidableEq, Repr

/-- Eine Fassung einer Vorschrift: die Dokumentnummer des RIS, der erste Tag und der letzte Tag (`none`: geltend). -/
structure Fassung where
  nor : String
  von : Datum
  bis : Option Datum
  deriving DecidableEq, Repr

/-- Eine Änderung des Markenschutzgesetzes durch ein Bundesgesetz: die Fundstelle und der Tag der Ausgabe des Stücks. -/
structure Aenderung where
  fundstelle : Bgbl
  ausgabe : Datum
  deriving DecidableEq, Repr

/-- Die Fassungen der Vorschriften, wie das RIS sie führt: `kundmachung` (in welchem Teil sonstige Kundmachungen der Bundesminister stehen: § 2 des Bundesgesetzblattes 1996, § 4 BGBlG 2004), `beginn` (§ 4 Abs 1 beziehungsweise § 11 Abs 1), `mschg4` und `mschg6`
(§ 4 und § 6 des Markenschutzgesetzes 1970); `verbindungSeit` der erste Tag der Fassung von § 4, die für lit c die Eignung zur Verbindung verlangt; `aenderungen` die Änderungen des Markenschutzgesetzes von 1993 bis 2012. -/
structure Rechtsgrundlagen where
  kundmachung : List Fassung
  beginn : List Fassung
  mschg4 : List Fassung
  mschg6 : List Fassung
  verbindungSeit : Datum
  aenderungen : List Aenderung
  deriving Repr

/-- Eine Instanz der Gruppe: eine Kundmachung. `titel` ist der Kurztitel des RIS; `fundstelle` das Gesetzblatt (Teil II); `nor` die Dokumentnummer des Kopfs (§ 0) und `nor1` die von Art. 1 (bei 27 Kundmachungen; bei den übrigen steht der Wortlaut im Kopf);
`ausgabe` der Tag der Kundmachung (Ausgabetag des Stücks) und `ausgabeBeleg` sein Beleg; `inkraft` das Inkrafttretensdatum des RIS; `stelle` das Ressort des kundmachenden Bundesministers laut Langtitel; `einvernehmen` das Ressort, mit dem Einvernehmen besteht, laut Wortlaut; `eingang` der Eingang;
`wirkung` die Wirkung; `geaendertDurch` die Fundstellen im Text ‚zuletzt geändert durch …‘; `einsicht` der Ort, wo das Zeichen zur Einsicht aufliegt, wörtlich; `gegenstaende` die Gegenstände laut Wortlaut; `langtitel` die Gegenstände laut Langtitel; `kurztitelGueter` die Güter, die der Kurztitel nennt;
`fussnote` die Fundstellen in der Fußnote des Textes. -/
structure Kundmachung where
  titel : String
  fundstelle : Bgbl
  gesetzesnummer : String
  nor : String
  nor1 : Option String
  ausgabe : Option Datum
  ausgabeBeleg : Option Beleg
  inkraft : Datum
  stelle : Option String
  einvernehmen : Option String
  eingang : Option Eingang
  wirkung : Option Wirkung
  geaendertDurch : List Bgbl
  einsicht : Option String
  gegenstaende : List Gegenstand
  langtitel : List Gegenstand
  kurztitelGueter : List Gut
  fussnote : List Bgbl
  deriving Repr

/-- Anzahl der Instanzen, bei denen die Prüfung `p` das Ergebnis `w` hat. -/
def zaehle (l : List Kundmachung) (p : Kundmachung → Wertung) (w : Wertung) : Nat :=
  (l.filter fun k => p k == w).length

/-! ## Fassungen der Vorschriften -/

/-- Die Fassung gilt am Tag `d`: nicht vor `von` und nicht nach `bis`. -/
def Fassung.gilt (f : Fassung) (d : Datum) : Bool :=
  Datum.le f.von d && (match f.bis with | some b => Datum.le d b | none => true)

/-- Die Fassung der Liste, die am Tag `d` gilt (`none`: keine). -/
def fassungAm (l : List Fassung) (d : Datum) : Option Fassung :=
  l.find? (·.gilt d)

/-- Die Fassungen schließen aneinander: jede, außer der letzten, endet am Tag vor dem Beginn der nächsten. -/
def aneinander : List Fassung → Bool
  | [] => true
  | [_] => true
  | f :: g :: rest =>
    (match f.bis with | some b => g.von == Datum.folgetag b | none => false) && aneinander (g :: rest)

/-- Seit diesem Tag teilt sich das Bundesgesetzblatt in die Teile I, II und III (§ 2 des Bundesgesetzblattes 1996, Fassung `NOR12015589`, 1. 1. 1997). -/
def teileSeit : Datum := ⟨1997, 1, 1⟩

/-- Seit diesem Tag gilt das Bundesgesetzblattgesetz 2004 (BGBl. I Nr. 100/2003): § 4 in der Fassung `NOR40045907`, 1. 1. 2004. -/
def bgblg2004Seit : Datum := ⟨2004, 1, 1⟩

/-! ## Fundstelle, Kundmachung und Inkrafttreten -/

/-- Die Fundstelle `a` ist älter als `b`: früherer Jahrgang, oder im selben Jahrgang und Teil die kleinere Nummer. Im selben Jahrgang in verschiedenen Teilen ist die Reihenfolge nicht entscheidbar (`none`). -/
def aelterAls (a b : Bgbl) : Option Bool :=
  if a.jahr < b.jahr then some true
  else if b.jahr < a.jahr then some false
  else if a.teil == b.teil then some (a.nr < b.nr)
  else none

/-- **Konsistenz des Bestands:** Der Jahrgang der Fundstelle ist das Jahr des Tages der Kundmachung: `ja`; sonst `nein` (Datenfehler); `offen`, wo der Ausgabetag nicht gelesen ist. -/
def jahrgangPasst (k : Kundmachung) : Wertung :=
  match k.ausgabe with
  | some a => ofBool (k.fundstelle.jahr == a.jahr)
  | none => offen

/-- **Konsistenz des Bestands:** Der Beleg des Ausgabetags passt zum Jahrgang: ‚BGBl. authentisch‘ (`bgblAuth`) führt das RIS ab 2004, davor steht der Tag im Kopf des gedruckten Stücks (`bgblPdf`): `ja`; sonst `nein`; `offen`, wo Beleg fehlt. -/
def belegPasst (k : Kundmachung) : Wertung :=
  match k.ausgabeBeleg with
  | some b => ofBool (b == (if bgblg2004Seit.jahr ≤ k.fundstelle.jahr then Beleg.bgblAuth else Beleg.bgblPdf))
  | none => offen

/-- **Rechtssatz (Beginn der Rechtsverbindlichkeit):** Die Kundmachung tritt, wo sie nichts anderes bestimmt, nach Ablauf des Tages der Kundmachung in Kraft (§ 4 Abs 1 des Bundesgesetzblattes 1996; § 11 Abs 1 BGBlG 2004: mit Ablauf des Tages der Freigabe zur Abfrage), also am Folgetag des Ausgabetags:
`ja`, wo das RIS dieses Inkrafttreten führt; `nein`, wo nicht (Datenfehler oder anderes Inkrafttreten, Kandidat, am Stück zu prüfen). Die Fassung der Vorschrift am Tag der Ausgabe muss im RIS stehen, sonst `offen`. **Annahme (anders als beim Teil):** Die Kundmachung hat rechtsverbindlichen Inhalt (§ 4 Abs 1 gilt nur, ‚soweit
… rechtsverbindende Kraft zukommt‘; der Teil II genügt schon wegen der Anordnung in anderen Rechtsvorschriften, siehe `teilPasst`); wer die Kundmachung für eine bloße Mitteilung hält, hält den Satz für gegenstandslos. Keine der 43 Kundmachungen bestimmt ein eigenes Inkrafttreten. -/
def inkraftStimmt (r : Rechtsgrundlagen) (k : Kundmachung) : Wertung :=
  match k.ausgabe with
  | some a => match fassungAm r.beginn a with
    | some _ => ofBool (k.inkraft == Datum.folgetag a)
    | none => offen
  | none => offen

/-- **Rechtssatz (Teil des Bundesgesetzblatts):** Sonstige Kundmachungen der Bundesminister **können** im Bundesgesetzblatt II verlautbart werden, **sofern sie rechtsverbindlichen Inhalt haben oder ihre Verlautbarung in anderen Rechtsvorschriften angeordnet ist** (§ 2 Abs 3 des Bundesgesetzblattes 1996, § 4 Abs 2 BGBlG 2004; nach BGBlG 2004 nur, soweit sie nicht im Teil III zu verlautbaren sind).
Hier trägt die **zweite Alternative**: § 4 Abs 1 Z 1 lit c und § 6 Abs 2 MSchG ordnen die Kundmachung ‚im Bundesgesetzblatt‘ an; der rechtsverbindliche Inhalt ist nicht Voraussetzung. Der Satz prüft den Teil: `ja`, wo die Fundstelle im Teil II steht und die Fassung der Vorschrift am Ausgabetag im RIS steht; `nein`, wo ein anderer Teil
(Kandidat am Stück: das Gesetz sieht für sonstige Kundmachungen der Bundesminister den Teil II vor, ‚können‘ ist keine Pflicht, der Teil III bleibt für Staatsverträge vorbehalten); `offen`, wo der Ausgabetag fehlt oder das RIS keine Fassung führt. -/
def teilPasst (r : Rechtsgrundlagen) (k : Kundmachung) : Wertung :=
  match k.ausgabe with
  | some a => match fassungAm r.kundmachung a with
    | some _ => ofBool (k.fundstelle.teil == BglTeil.ii)
    | none => offen
  | none => offen

/-! ## Eingang, Einsicht -/

/-- Der Eingang, der zur Wirkung gehört: ‚§ 4 Abs. 1 Z 1 lit. c‘ für den Ausschluss von der Registrierung, ‚§ 6 Abs. 2‘ für die Anwendung des Verbots nach § 6 Abs 1. -/
def eingangErwartet : Wirkung → Eingang
  | .ausschluss => ⟨4, 1, some 1, some "c"⟩
  | .verbot => ⟨6, 2, none, none⟩

/-- **Rechtssatz (Grundlage):** Der Eingang der Kundmachung nennt die Vorschrift, die ihre Wirkung trägt (Ausschluss von der Registrierung: § 4 Abs 1 Z 1 lit c; Anwendung des Verbots auf ausländische Zeichen: § 6 Abs 2), und die Fassung dieser Vorschrift gilt am Tag der Kundmachung (die Kette `mschg4`
beziehungsweise `mschg6` hat dort eine Fassung): `ja`; nennt der Eingang eine andere Vorschrift, `nein` (Kandidat für einen Schreibfehler im RIS, am Stück zu prüfen); `offen`, wo kein Eingang, keine Wirkung oder kein Ausgabetag gelesen ist oder keine Fassung am Tag steht. -/
def grundlagePasst (r : Rechtsgrundlagen) (k : Kundmachung) : Wertung :=
  match k.wirkung, k.eingang, k.ausgabe with
  | some w, some e, some a =>
    match fassungAm (match w with | .ausschluss => r.mschg4 | .verbot => r.mschg6) a with
    | some _ => ofBool (e == eingangErwartet w)
    | none => offen
  | _, _, _ => offen

/-- **Rechtssatz (Verlautbarung der Darstellung, § 6 Abs 2 letzter Satz MSchG, über § 4 Abs 1 Z 1 lit c):** ‚Wird in die Kundmachung keine Darstellung der amtlichen Ausführungsform des Zeichens aufgenommen, so ist zu verlautbaren, wo eine solche Darstellung öffentlich zugänglich ist.‘
Eingabe `darstellung`: ob das Stück eine Darstellung enthält (**ohne Voreinstellung**, steht nicht im Text des RIS). Ergebnis: `ja`, wo das Stück eine Darstellung enthält (`ja`) oder die Kundmachung den Ort der Einsicht nennt; `nein`, wo es keine Darstellung enthält und keinen Ort nennt; `offen` sonst. -/
def einsichtVerlautbart (darstellung : Wertung) (k : Kundmachung) : Wertung :=
  match k.eingang with
  | none => offen
  | some _ => oder darstellung (ofBool k.einsicht.isSome)

/-! ## Rechtsfolge: Ausschluss von der Registrierung -/

/-- Die Eingaben zur Rechtsfrage, ob ein Zeichen nach § 4 Abs 1 Z 1 lit c ausgeschlossen ist; alle sind Tatsachen, offene Rechtsfragen oder Auslegungen, die in **keiner Kundmachung** stehen (**ohne Voreinstellung**):
`Zeichen.organisation` und `Zeichen.gut`: das Zeichen ist dieses Gut dieser Organisation (die Organisation wörtlich wie im Wortlaut der Kundmachung); die Kundmachung muss dieses Gut dieser Organisation nennen, sonst deckt sie das Zeichen nicht (BGBl. II Nr. 106/2003 nennt für die Europäische Agentur für Sicherheit und Gesundheitsschutz Name und Emblem, nicht die Abkürzung);
`ausschliesslich` das Zeichen besteht ausschließlich aus diesem Gut (§ 4 Abs 1 Z 1: ‚ausschließlich bestehen … aus Zeichen‘); `mitgliedPariser` der Organisation gehört ein Mitgliedsland des Pariser Verbandes an; `verbindung` die Eintragung ist geeignet, beim Publikum den Eindruck einer Verbindung zur Organisation hervorzurufen oder darüber irrezuführen (Voraussetzung der Fassung seit 14. 1. 2019);
`mitgeteiltSeitZweiMonaten` (**Auslegung**, nur für `ausgeschlossenNachLitCUndPvue`): die Organisation hat ihr Zeichen durch Vermittlung des Internationalen Büros mitgeteilt (Art. 6 ter Abs 3 lit b PVÜ), und der Eingang der Mitteilung liegt mehr als zwei Monate vor der **Eintragung** der Marke (Abs 6; nicht vor dem Tag `d`, wenn `d` die Anmeldung ist). -/
structure Zeichen where
  organisation : String
  gut : Gut
  ausschliesslich : Wertung
  mitgliedPariser : Wertung
  verbindung : Wertung
  mitgeteiltSeitZweiMonaten : Wertung
  deriving Repr

/-- Die Kundmachung nennt das Gut `g` der Organisation `o` (die Organisation wörtlich wie im Wortlaut; die Abkürzung selbst muss nicht im Text stehen, es genügt, dass die Kundmachung ‚die Abkürzung‘ schützt). -/
def nenntGut (k : Kundmachung) (o : String) (g : Gut) : Bool :=
  k.gegenstaende.any fun x => x.organisation == o && x.gueter.any (·.gut == g)

/-- **Rechtsfolge nach dem Wortlaut von § 4 Abs 1 Z 1 lit c MSchG** (dreiwertig, Kleene; kein Verstoß-Satz): Ein Zeichen, das am **maßgeblichen Tag `d`** (**Eingabe ohne Vorgabe**: Tag der Anmeldung, Tag der Entscheidung oder Tag des Löschungsantrags; siehe § 81c Abs 1 und § 77f Abs 1 und 2 im Kopf) zu beurteilen ist, ist **nach lit c ausgeschlossen** (`ja`), wenn die Kundmachung in Kraft ist
(`d` nicht vor dem Inkrafttreten laut RIS; am Ausgabetag ist sie bereits kundgemacht, aber noch nicht in Kraft), das Zeichen ein von ihr genanntes Gut der Organisation ist (`nenntGut`), es ausschließlich daraus besteht, ein Mitgliedsland des Pariser Verbandes der Organisation angehört, und seit 14. 1. 2019 (`verbindungSeit`) zusätzlich die Eignung zur Verbindung gegeben ist. Die Fassung von § 4 am Tag `d` muss im RIS stehen, sonst `offen`.
`nein` heißt **nicht nach lit c ausgeschlossen** (die Kundmachung ist an `d` noch nicht in Kraft, sie nennt das Gut dieser Organisation nicht, oder eine Eingabe ist `nein`); andere Ausschlussgründe (etwa § 4 Abs 1 Z 7) bleiben unberührt. Die Mitteilung und die Zwei-Monats-Frist der Pariser Verbandsübereinkunft sind hier **nicht** Voraussetzung (siehe `ausgeschlossenNachLitCUndPvue`).
Gilt nur für die Wirkung ‚Ausschluss‘ (`Wirkung.ausschluss`); bei der Anwendung des Verbots (§ 6 Abs 2, kein Ausspruch nach lit c) und wo die Wirkung fehlt, `offen`. Keine Fassung von § 4 am Tag `d`: `offen`. -/
def ausgeschlossenNachLitC (z : Zeichen) (r : Rechtsgrundlagen) (d : Datum) (k : Kundmachung) : Wertung :=
  match k.wirkung with
  | some .ausschluss =>
    match fassungAm r.mschg4 d with
    | none => offen
    | some _ =>
      if Datum.lt d k.inkraft then nein
      else if !nenntGut k z.organisation z.gut then nein
      else
        let basis := und z.ausschliesslich z.mitgliedPariser
        if Datum.le r.verbindungSeit d then und basis z.verbindung else basis
  | _ => offen

/-- **Auslegung (Pariser Verbandsübereinkunft):** Wie `ausgeschlossenNachLitC`, zusätzlich mit der Mitteilung der Organisation durch das Internationale Büro und der Zwei-Monats-Frist (Art. 6 ter Abs 3 lit b und Abs 6 PVÜ) als weiterer Voraussetzung (`Zeichen.mitgeteiltSeitZweiMonaten`). Der Wortlaut von lit c nennt diese Voraussetzung nicht; ob die Übereinkunft sie innerstaatlich zu einer Voraussetzung macht, ist **Auslegung**.
Wo `ausgeschlossenNachLitC` `ja` und die Mitteilung `nein` ergibt, unterscheiden sich die beiden Lesarten. `nein` heißt hier **nach lit c nicht oder nach der Auslegung nicht ausgeschlossen**; wo `ausgeschlossenNachLitC` nicht anwendbar ist (Wirkung ‚Verbot‘, keine Fassung von § 4), `offen`. -/
def ausgeschlossenNachLitCUndPvue (z : Zeichen) (r : Rechtsgrundlagen) (d : Datum) (k : Kundmachung) : Wertung :=
  match k.wirkung, fassungAm r.mschg4 d with
  | some .ausschluss, some _ => und (ausgeschlossenNachLitC z r d k) z.mitgeteiltSeitZweiMonaten
  | _, _ => offen

/-! ## Angaben im Text: Hinweise -/

/-- Die jüngste Änderung des Markenschutzgesetzes, die vor dem Tag `a` ausgegeben wurde (`none`: keine). -/
def letzteAenderung (r : Rechtsgrundlagen) (a : Datum) : Option Aenderung :=
  r.aenderungen.foldl (fun acc x =>
    if Datum.lt x.ausgabe a then
      (match acc with
       | some y => if Datum.lt y.ausgabe x.ausgabe then some x else acc
       | none => some x)
    else acc) none

/-- **Hinweis (`nein` ist kein Verstoß):** Die Angabe ‚zuletzt geändert durch …‘ im Text nennt die jüngste Änderung des Markenschutzgesetzes, die vor dem Tag der Kundmachung ausgegeben wurde, und nur Änderungen der Liste: `ja`; nennt der Text eine ältere (der Text zählt eine spätere Novelle nicht), `nein`; `offen`, wo
nichts genannt ist, der Ausgabetag fehlt oder keine Änderung vor dem Tag liegt. Der Satz prüft den Text gegen die Änderungen im RIS; er sagt nichts über die Wirksamkeit der Kundmachung. -/
def zuletztGeaendertStimmt (r : Rechtsgrundlagen) (k : Kundmachung) : Wertung :=
  match k.ausgabe with
  | none => offen
  | some a =>
    match letzteAenderung r a with
    | none => offen
    | some l =>
      if k.geaendertDurch.isEmpty then offen
      else ofBool (k.geaendertDurch.contains l.fundstelle && k.geaendertDurch.all fun f => r.aenderungen.any (·.fundstelle == f))

/-- Die Güter eines Gegenstands (ohne Zahl und ‚neu‘). -/
def guetersorten (g : Gegenstand) : List Gut := g.gueter.map (·.gut)

/-- **Hinweis (`nein` ist kein Verstoß):** Der Kurztitel nennt dieselben Güter in derselben Reihenfolge wie der Wortlaut beim ersten Gegenstand: `ja`; sonst `nein` (der Kurztitel nennt andere Güter, etwa weniger oder in anderer Reihenfolge; Kurztitel und Wortlaut sind zwei Texte desselben Gesetzes, bei Abweichung gilt der Wortlaut); `offen`, wo kein Gegenstand gelesen ist. -/
def kurztitelPasst (k : Kundmachung) : Wertung :=
  match k.gegenstaende with
  | [] => offen
  | g :: _ => ofBool (k.kurztitelGueter == guetersorten g)

/-- **Hinweis (`nein` ist kein Verstoß):** Der Langtitel nennt dieselben Gegenstände wie der Wortlaut (Organisation und Güter einschließlich Zahl und ‚neu‘, ohne Sprachen): `ja`; sonst `nein` (Widerspruch zwischen Langtitel und Wortlaut, bei Abweichung gilt der Wortlaut); `offen`, wo kein Gegenstand gelesen ist. -/
def langtitelPasst (k : Kundmachung) : Wertung :=
  if k.gegenstaende.isEmpty || k.langtitel.isEmpty then offen
  else ofBool (k.langtitel.map (fun g => (g.organisation, g.gueter)) == k.gegenstaende.map (fun g => (g.organisation, g.gueter)))

/-- **Hinweis (`nein` ist kein Verstoß):** Wo die Kundmachung ‚die Abkürzung‘ schützt, nennt der Text sie selbst (in Klammern hinter der Organisation): `ja`; sonst `nein` (der Text sagt ‚die Abkürzung‘ und verweist auf das Markenregister, **ohne sie zu nennen**: welche Abkürzung geschützt ist, steht nicht in der Kundmachung);
`offen`, wo kein Gegenstand eine Abkürzung als Gut hat. -/
def abkuerzungGenannt (k : Kundmachung) : Wertung :=
  let mit := k.gegenstaende.filter fun g => g.gueter.any (·.gut == Gut.abkuerzung)
  if mit.isEmpty then offen else ofBool (mit.all (·.abkuerzung.isSome))

/-- Alle Abkürzungen der Gegenstände der Liste, jeweils mit der Organisation, in der Reihenfolge der Liste. -/
def abkuerzungenMitOrganisation (l : List Kundmachung) : List (String × String) :=
  l.flatMap fun k => k.gegenstaende.filterMap fun g => g.abkuerzung.map fun a => (a, g.organisation)

/-- **Hinweis (`nein` ist kein Verstoß, nur auffällig):** Jede Abkürzung, die der Text der Kundmachung in Klammern nennt, gehört in der Liste nur zu **einer** Organisation (dieselbe Abkürzung für verschiedene Organisationen ist kein Rechtsverstoß, aber auffällig): `ja`; sonst `nein`; `offen`, wo die Kundmachung keine Abkürzung nennt.
Der Hinweis gilt nur für die Liste (die Gruppe), nicht für den ganzen Bestand des Bundesrechts (OECD, EZB und andere Organisationen haben weitere Kundmachungen außerhalb der Gruppe). -/
def abkuerzungEindeutig (l : List Kundmachung) (k : Kundmachung) : Wertung :=
  let eigene := k.gegenstaende.filterMap fun g => g.abkuerzung.map fun a => (a, g.organisation)
  if eigene.isEmpty then offen
  else ofBool (eigene.all fun (a, o) => (abkuerzungenMitOrganisation l).all fun (a', o') => a != a' || o == o')

/-- Die Kundmachung `v` ist vor `k` ausgegeben und nennt für dieselbe Organisation ein Emblem. -/
def hatVorgaengerEmblem (v k : Kundmachung) (org : String) : Bool :=
  (match v.ausgabe, k.ausgabe with
   | some a, some b => Datum.lt a b
   | _, _ => false) && v.gegenstaende.any fun g => g.organisation == org && g.gueter.any (·.gut == Gut.emblem)

/-- **Hinweis (`nein` ist kein Verstoß):** Wo der Text von einem ‚neuen‘ Emblem spricht, hat dieselbe Organisation (derselbe Wortlaut des Namens) in einer früheren Kundmachung der Liste ein Emblem erhalten: `ja`; sonst `nein` (die frühere Kundmachung fehlt in der Gruppe oder lautet anders; **die Gruppe führt nur den geltenden Bestand**, ein außer Kraft getretener Vorgänger fehlt deshalb, so BGBl. II Nr. 337/2005 vor Nr. 389/2009); `offen`, wo kein ‚neues‘ Gut vorkommt. -/
def neuesEmblemVorgaenger (l : List Kundmachung) (k : Kundmachung) : Wertung :=
  let neue := k.gegenstaende.filter fun g => g.gueter.any (·.neu)
  if neue.isEmpty then offen
  else ofBool (neue.all fun g => l.any fun v => v.fundstelle != k.fundstelle && hatVorgaengerEmblem v k g.organisation)

/-! ## Konsistenz des Bestands -/

/-- **Konsistenz des Bestands:** Jede Fußnote der Kundmachung (‚Kundgemacht in BGBl. …‘) ist älter als die Kundmachung: `ja`; sonst `nein`; `offen`, wo es keine Fußnote gibt. -/
def fussnoteAelter (k : Kundmachung) : Wertung :=
  if k.fussnote.isEmpty then offen
  else k.fussnote.foldl (fun r f => und r (match aelterAls f k.fundstelle with | some b => ofBool b | none => offen)) ja

/-- **Konsistenz des Bestands:** Die Ausgabetage folgen der Nummernfolge im selben Jahrgang: keine Kundmachung mit kleinerer Nummer ist nach einer mit größerer Nummer ausgegeben worden: `ja`; sonst `nein` (Datenfehler); `offen`, wo der Ausgabetag fehlt. -/
def ausgabeFolgtNummer (l : List Kundmachung) (k : Kundmachung) : Wertung :=
  match k.ausgabe with
  | none => offen
  | some a =>
    ofBool (l.all fun v => match v.ausgabe with
      | some b => v.fundstelle.jahr != k.fundstelle.jahr || (!(v.fundstelle.nr < k.fundstelle.nr) || Datum.le b a)
      | none => true)

/-- Der Rang einer Bezeichnung des kundmachenden Ressorts in der Zeit: ‚wirtschaftliche Angelegenheiten‘ (bis 2000), ‚Verkehr, Innovation und Technologie‘ (ab 2000). Andere Bezeichnungen haben keinen Rang. -/
def stelleRang (s : String) : Option Nat :=
  if s == "wirtschaftliche Angelegenheiten" then some 0
  else if s == "Verkehr, Innovation und Technologie" then some 1
  else none

/-- Der Rang einer Bezeichnung des Ressorts, mit dem Einvernehmen besteht: ‚auswärtige Angelegenheiten‘ (bis 2007), ‚europäische und internationale Angelegenheiten‘ (ab 2008). -/
def einvernehmenRang (s : String) : Option Nat :=
  if s == "auswärtige Angelegenheiten" then some 0
  else if s == "europäische und internationale Angelegenheiten" then some 1
  else none

/-- Die Bezeichnung `s` (nach `feld` gelesen, am Tag `a` ausgegeben) ist bekannt, und keine Kundmachung der Liste mit einem früheren Rang ist nach ihr ausgegeben (und keine mit einem späteren davor); Kundmachungen ohne Bezeichnung oder ohne Ausgabetag zählen nicht. -/
def ressortFolgtBei (rang : String → Option Nat) (feld : Kundmachung → Option String) (l : List Kundmachung) (s : String) (a : Datum) : Bool :=
  match rang s with
  | none => false
  | some r => l.all fun v => match feld v, v.ausgabe with
    | some s', some a' => match rang s' with
      | some r' => (!Datum.lt a' a || r' ≤ r) && (!Datum.lt a a' || r ≤ r')
      | none => true
    | _, _ => true

/-- **Konsistenz des Bestands (keine Rechtsaussage):** Die Bezeichnungen des kundmachenden Ressorts (`stelle`) und des Ressorts, mit dem Einvernehmen besteht (`einvernehmen`), sind bekannt und wechseln nur in der Reihenfolge der Zeit: keine Kundmachung mit einem früheren Rang ist nach einer mit einem späteren ausgegeben
(die Zuständigkeit nach dem Bundesministeriengesetz ist nicht modelliert): `ja`; sonst `nein` (Datenfehler, Schreibfehler im RIS oder eine neue Bezeichnung, die der Satz nicht kennt); `offen`, wo Stelle, Einvernehmen oder Ausgabetag fehlen. -/
def ressortFolgt (l : List Kundmachung) (k : Kundmachung) : Wertung :=
  match k.stelle, k.einvernehmen, k.ausgabe with
  | some s, some e, some a => ofBool (ressortFolgtBei stelleRang (·.stelle) l s a && ressortFolgtBei einvernehmenRang (·.einvernehmen) l e a)
  | _, _, _ => offen

/-- **Konsistenz des Bestands:** Alle Angaben, die der Erzeuger lesen soll, sind gelesen: Ausgabetag, Beleg, Stelle, Einvernehmen, Eingang, Wirkung, Einsicht, mindestens ein Gegenstand mit Organisation und mindestens einem Gut, der Langtitel nennt mindestens einen Gegenstand: `ja`; sonst `nein` (Muster nicht getroffen). -/
def gelesen (k : Kundmachung) : Wertung :=
  ofBool (k.ausgabe.isSome && k.ausgabeBeleg.isSome && k.stelle.isSome && k.einvernehmen.isSome && k.eingang.isSome && k.wirkung.isSome && k.einsicht.isSome
    && !k.gegenstaende.isEmpty && k.gegenstaende.all (fun g => !g.organisation.isEmpty && !g.gueter.isEmpty) && !k.langtitel.isEmpty)

end AustrianLawLean.Gruppen.Embleme
