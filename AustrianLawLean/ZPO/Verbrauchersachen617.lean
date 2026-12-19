import AustrianLawLean.KSchG.Geltungsbereich
import AustrianLawLean.ZPO.NichtigkeitWiederaufnahme529
import AustrianLawLean.ZPO.RechtsbehelfGegenSchiedsspruch611
import AustrianLawLean.ZPO.AuslaendischeSchiedssprueche614
import AustrianLawLean.ZPO.Schiedsverfahren577

/-!
# Sonderbestimmungen für Verbraucher und Arbeitsrechtssachen im Schiedsverfahren (§§ 617 und 618 ZPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 617 (`NOR40152968`), § 618 (`NOR40152969`).

Zitate:
* **§ 617 ZPO:**
  * § 617 Abs 1: „Schiedsvereinbarungen zwischen einem Unternehmer und einem Verbraucher können wirksam nur für bereits entstandene Streitigkeiten abgeschlossen werden.“
  * § 617 Abs 2 Satz 1: „Schiedsvereinbarungen, an denen ein Verbraucher beteiligt ist, müssen in einem von diesem eigenhändig unterzeichneten Dokument enthalten sein.“
  * § 617 Abs 2 Satz 2: „Andere Vereinbarungen als solche, die sich auf das Schiedsverfahren beziehen, darf dieses nicht enthalten.“
  * § 617 Abs 3: „Bei Schiedsvereinbarungen zwischen einem Unternehmer und einem Verbraucher ist dem Verbraucher vor Abschluss der Schiedsvereinbarung eine schriftliche Rechtsbelehrung über die wesentlichen Unterschiede zwischen einem Schiedsverfahren und einem Gerichtsverfahren zu erteilen.“
  * § 617 Abs 4 Satz 1: „In Schiedsvereinbarungen zwischen Unternehmern und Verbrauchern muss der Sitz des Schiedsgerichts festgelegt werden.“
  * § 617 Abs 4 Satz 2: „Das Schiedsgericht darf zur mündlichen Verhandlung und zur Beweisaufnahme nur dann an einem anderen Ort zusammentreten, wenn der Verbraucher dem zugestimmt hat oder der Beweisaufnahme am Sitz des Schiedsgerichts erhebliche Schwierigkeiten entgegenstehen.“
  * § 617 Abs 5: „Wurde die Schiedsvereinbarung zwischen einem Unternehmer und einem Verbraucher geschlossen, und hat der Verbraucher weder bei Abschluss der Schiedsvereinbarung noch zu dem Zeitpunkt, zu dem eine Klage anhängig gemacht wird, seinen Wohnsitz, gewöhnlichen Aufenthalt oder Beschäftigungsort in dem Staat, in welchem das Schiedsgericht seinen Sitz hat, so ist die Schiedsvereinbarung nur zu beachten, wenn sich der Verbraucher darauf beruft.“
  * § 617 Abs 6 Satz 1: „Ein Schiedsspruch ist auch dann aufzuheben, wenn in einem Schiedsverfahren, an dem ein Verbraucher beteiligt ist,“
  * § 617 Abs 6 Z 1: „gegen zwingende Rechtsvorschriften verstoßen wurde, deren Anwendung auch bei einem Sachverhalt mit Auslandsberührung durch Rechtswahl der Parteien nicht abbedungen werden könnte, oder“
  * § 617 Abs 6 Z 2: „die Voraussetzungen vorhanden sind, unter denen nach § 530 Abs. 1 Z 6 und 7 ein gerichtliches Urteil mittels Wiederaufnahmsklage angefochten werden kann; diesfalls ist die Frist für die Aufhebungsklage nach den Bestimmungen über die Wiederaufnahmsklage zu beurteilen.“
  * § 617 Abs 7: „Hat das Schiedsverfahren zwischen einem Unternehmer und einem Verbraucher stattgefunden, so ist der Schiedsspruch auch aufzuheben, wenn die schriftliche Rechtsbelehrung nach Abs. 3 nicht erteilt wurde.“
  * § 617 Abs 8 Satz 1: „In Schiedsverfahren, in denen ein Verbraucher Partei ist, ist für die Klage auf Aufhebung eines Schiedsspruchs und die Klage auf Feststellung des Bestehens oder Nichtbestehens eines Schiedsspruchs sowie für Verfahren in Angelegenheiten nach dem dritten Titel in erster Instanz ohne Rücksicht auf den Wert des Streitgegenstandes das die Gerichtsbarkeit in bürgerlichen Rechtssachen ausübende Landesgericht zuständig, das in der Schiedsvereinbarung bezeichnet oder dessen Zuständigkeit nach § 104 JN vereinbart wurde oder, wenn eine solche Bezeichnung oder Vereinbarung fehlt, in dessen Sprengel der Sitz des Schiedsgerichts liegt.“
  * § 617 Abs 8 Satz 2: „Ist auch der Sitz des Schiedsgerichts noch nicht bestimmt oder liegt dieser im Fall des § 612 nicht in Österreich, so ist das Handelsgericht Wien zuständig.“
  * § 617 Abs 9: „Ist die dem Schiedsspruch zugrundeliegende Rechtsstreitigkeit eine Handelssache im Sinn des § 51 JN, so entscheidet das Landesgericht in Ausübung der Gerichtsbarkeit in Handelssachen, in Wien das Handelsgericht Wien.“
  * § 617 Abs 10: „Das Verfahren über die Klage auf Aufhebung eines Schiedsspruchs und die Klage auf Feststellung des Bestehens oder Nichtbestehens eines Schiedsspruchs richtet sich nach den Bestimmungen dieses Gesetzes, das Verfahren in Angelegenheiten nach dem dritten Titel richtet sich nach den allgemeinen Bestimmungen des Außerstreitgesetzes.“
  * § 617 Abs 11: „Auf Antrag einer Partei kann die Öffentlichkeit auch ausgeschlossen werden, wenn ein berechtigtes Interesse daran dargetan wird.“
* **§ 618 ZPO:**
  * § 618 Satz 1: „Für Schiedsverfahren in Arbeitsrechtssachen nach § 50 Abs. 1 ASGG gilt § 617 Abs. 2 bis Abs. 8 und Abs. 10 und 11 sinngemäß, wobei an die Stelle der die Gerichtsbarkeit in bürgerlichen Rechtssachen ausübenden Landesgerichte die Landesgerichte als Arbeits- und Sozialgerichte treten, an die Stelle des Handelsgerichts Wien das Arbeits- und Sozialgericht Wien; das Verfahren über die Klage auf Aufhebung eines Schiedsspruchs und die Klage auf Feststellung des Bestehens oder Nichtbestehens eines Schiedsspruchs richtet sich nach den Bestimmungen des Arbeits- und Sozialgerichtsgesetzes.“
  * § 618 Satz 2: „Der Oberste Gerichtshof entscheidet durch einen nach den Grundsätzen der §§ 10 ff. ASGG zusammengesetzten Senat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 617 (5 Treffer), § 618 (0 Treffer). Zu § 618 gibt es keinen Treffer (0 Treffer heißt nur: Unter der Norm „ZPO §N“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist damit nicht geprüft). Alle Treffer gelesen. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 617, OGH **RS0142717** (`ECLI:AT:OGH0002:2026:RS0142717`, 18ONc3/25y; 2026-01-12): »Die Unzuständigkeit des Obersten Gerichtshofs nach § 617 Abs 8 ZPO gilt für Schiedsverfahren, an denen ein Verbraucher beteiligt ist, unabhängig davon, ob es sich bei den anderen Parteien um Verbraucher oder Unternehmer handelt.« Einordnung: Zu Abs 8: Die Unzuständigkeit des Obersten Gerichtshofs gilt bei jeder Verbraucherbeteiligung, unabhängig davon, ob die anderen Parteien Verbraucher oder Unternehmer sind. Modelliert als `verbraucherBeteiligt617` (ein Verbraucher unter den Parteien genügt) und `oghUnzustaendig617`; Satz `verbraucherBeteiligt617_andere_unerheblich`.
* § 617, OGH **RS0142718** (`ECLI:AT:OGH0002:2026:RS0142718`, 18ONc3/25y; 2026-01-12): »Der Verbraucherbegriff richtet sich nach dem KSchG. Das gilt auch, wenn es sich um eine im Ausland wohnhafte oder ansässige Schiedsvertragspartei handelt« Einordnung: Der Verbraucherbegriff richtet sich nach dem KSchG, auch bei ausländischem Wohnsitz oder Sitz einer Partei. Modelliert über `Beteiligter617` mit den Merkmalen des § 1 KSchG (`KSchG.Geltungsbereich.Partei`); siehe Spannungen.
* § 617, OGH **RS0129262** (`ECLI:AT:OGH0002:2013:RS0129262`, 6Ob43/13m; 2013-12-16): »§ 617 ZPO bezieht sich nach Wortlaut und systematischer Stellung unzweifelhaft auf alle Schiedsverfahren mit Sitz des Schiedsgerichts in Österreich. Lediglich dann, wenn der Schiedsort nicht in Österreich liegt, ist § 617 ZPO ‑ ebenso wie die übrigen Bestimmungen des Vierten Abschnitts ‑ nicht anzuwenden; die Benachteiligung einer schwächeren Partei kann diesfalls in Österreich nur im Rahmen der Anerkennung und Vollstreckung des ausländischen Schiedsspruchs wahrgenommen werden.« Einordnung: § 617 gilt für alle Schiedsverfahren mit Sitz in Österreich, bei Schiedsort im Ausland nicht (die Benachteiligung einer schwächeren Partei ist dort nur bei der Anerkennung und Vollstreckung wahrzunehmen). Deckt sich mit § 577 Abs 1 und 2; Satz `p617_nur_bei_inlaendischem_sitz`.
* § 617, OGH **RS0129264** (`ECLI:AT:OGH0002:2013:RS0129264`, 6Ob43/13m; 2013-12-16): »Die Verbrauchereigenschaft einer im Ausland wohnhaften oder ansässigen ausländischen Schiedsvertragspartei nach § 617 ZPO ist nach österreichischem Recht zu beurteilen. Dies schließt allerdings nicht aus, ausländische Rechtsträger im Hinblick auf ihre Ausgestaltung und die Ähnlichkeit zu vom österreichischen Gesetzgeber als Unternehmer eingestuften juristischen Personen in Analogie zu § 2 UGB auch für Zwecke des § 617 ZPO als Unternehmer zu qualifizieren.« Einordnung: Die Verbrauchereigenschaft einer ausländischen Partei richtet sich nach österreichischem Recht; ausländische Rechtsträger können wegen Ausgestaltung und Ähnlichkeit zu inländischen Unternehmern in Analogie zu § 2 UGB als Unternehmer gelten. Modelliert als Eingabe `auslaendischAnalogUnternehmerUGB` in `Beteiligter617`; siehe Spannungen.
* § 617, OGH **RS0129263** (`ECLI:AT:OGH0002:2013:RS0129263`, 6Ob43/13m; 2013-12-16): »§ 617 ZPO ist auch auf Schiedsvereinbarungen für gesellschaftsrechtliche Streitigkeiten anzuwenden.« Einordnung: § 617 gilt auch für Schiedsvereinbarungen über gesellschaftsrechtliche Streitigkeiten. Der Wortlaut hat keine Beschränkung nach dem Streitgegenstand; das Modell hat dafür keinen Parameter (kein Widerspruch).

## Spannungen

### Verbraucherbegriff bei ausländischen Parteien: KSchG und Analogie zu § 2 UGB
**Art:** Analogie

**Wortlaut:** § 617 Abs 1 ZPO: „Schiedsvereinbarungen zwischen einem Unternehmer und einem Verbraucher können wirksam nur für bereits entstandene Streitigkeiten abgeschlossen werden.“ (`NOR40152968`)

**Rechtsprechung:** OGH RS0142718, eine Entscheidung von 2026: »Der Verbraucherbegriff richtet sich nach dem KSchG. Das gilt auch, wenn es sich um eine im Ausland wohnhafte oder ansässige Schiedsvertragspartei handelt« OGH RS0129264, eine Entscheidung von 2013: »Die Verbrauchereigenschaft einer im Ausland wohnhaften oder ansässigen ausländischen Schiedsvertragspartei nach § 617 ZPO ist nach österreichischem Recht zu beurteilen. Dies schließt allerdings nicht aus, ausländische Rechtsträger im Hinblick auf ihre Ausgestaltung und die Ähnlichkeit zu vom österreichischen Gesetzgeber als Unternehmer eingestuften juristischen Personen in Analogie zu § 2 UGB auch für Zwecke des § 617 ZPO als Unternehmer zu qualifizieren.«

**Modell:** Der Wortlaut definiert ‚Unternehmer‘ und ‚Verbraucher‘ nicht. `istVerbraucher617` rechnet § 1 KSchG (`istUnternehmer`) und lässt für ausländische Rechtsträger die Analogie als Eingabe ohne Voreinstellung; trifft sie zu, ist die Partei kein Verbraucher, ist sie offen, ist das Ergebnis `offen`. Satz `verbraucher617_beispiele`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Beteiligt‘, ‚zwischen Unternehmer und Verbraucher‘, ‚Partei ist‘:** § 617 verwendet drei Wendungen (Abs 2 und 6: ‚an dem ein Verbraucher beteiligt ist‘; Abs 1, 3, 4, 5, 7: ‚zwischen einem Unternehmer und einem Verbraucher‘; Abs 8: ‚ein Verbraucher Partei ist‘). Das Modell unterscheidet `verbraucherBeteiligt617` (ein Verbraucher unter den Parteien) und `zwischenUnternehmerUndVerbraucher617` (ein Unternehmer und ein Verbraucher). Bei mehr als zwei Parteien liest es ‚zwischen‘ so, dass beide Gruppen vertreten sind (Annahme).
* **Rechtsfolge eines Verstoßes gegen Abs 2 bis 4:** Der Text nennt für ‚müssen‘ und ‚darf nicht‘ keine Rechtsfolge (nur Abs 7 knüpft an Abs 3 die Aufhebung des Schiedsspruchs). Das Modell rechnet den Befund (`Einhaltung617`: erfüllt oder verletzt) und leitet keine Unwirksamkeit ab.
* **Abs 4 Satz 2, ‚erhebliche Schwierigkeiten‘:** Die Schwierigkeiten werden der ‚Beweisaufnahme am Sitz‘ zugeschrieben; ob sie auch das Zusammentreten zur mündlichen Verhandlung rechtfertigen, sagt der Text nicht. `zusammentretenAnAnderemOrt617` hat die Lesart als Eingabe (`Lesart617Abs4`, ohne Voreinstellung; Satz `abs4_satz2_617_lesarten_gehen_auseinander`). Satz 2 nennt ‚den Verbraucher‘ im Zusammenhang des Satzes 1: Ohne Unternehmer-Verbraucher-Vereinbarung ist er ‚nicht geregelt‘ (Parteienliste als Eingabe; Satz `abs4_satz2_617_ohne_verbraucher`).
* **Abs 5, ‚nur zu beachten, wenn‘:** Eine notwendige Bedingung (`ausgeschlossen`, wenn sich der Verbraucher nicht darauf beruft); beruft er sich, folgt daraus allein nichts.
* **Abs 6 und 7:** ‚Auch dann‘ und ‚auch aufzuheben‘ ergänzen die Gründe des § 611 Abs 2; `aufhebungInVerbrauchersachen617` rechnet beides zusammen (zusätzlicher Grund: ganz aufzuheben).
* **Abs 6 Z 2, Frist:** Im Fall des Abs 6 Z 2 gilt die Frist nach der Wiederaufnahmsklage (`fristFuerGrund617`, gerechnet über `klageRechtzeitig611`); für die anderen Gründe die Dreimonatsfrist des § 611 Abs 4.
* **Abs 8 Satz 2, ‚im Fall des § 612 nicht in Österreich‘:** Nur bei der Feststellungsklage zählt ein Sitz im Ausland; für andere Verfahren bei Sitz im Ausland regelt Abs 8 nichts (`gericht617`: ‚nicht geregelt‘).
* **§ 618, Verweis ‚sinngemäß‘:** Welche Partei in einer Arbeitsrechtssache die Rolle des Verbrauchers oder Unternehmers (Abs 2 bis 7) einnimmt, sagt § 618 nicht. Das Modell rechnet die Liste der anzuwendenden Absätze (`absatzSinngemaessAnzuwenden618`), die Ersetzung der Gerichte (`arbeitsGericht618` aus `gericht617`), das Verfahrensrecht und den Senat, nicht die Rollen der Parteien.

## Befunde

Das Modul `Verbrauchersachen617` bildet §§ 617 und 618 in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Verbraucherbegriff (`verbraucher617_beispiele`, `verbraucherBeteiligt617_andere_unerheblich`):** § 1 KSchG mit der Analogie für ausländische Rechtsträger (RS0129264); ein Verbraucher unter den Parteien genügt für Abs 2, 6 und 8 (RS0142717).
* **Schiedsvereinbarung (`abs1_617_beispiele`, `abs2_617_beispiele`, `abs3_abs4_617_beispiele`, `abs4_satz2_617_beispiele`, `abs4_satz2_617_lesarten_gehen_auseinander`, `abs4_satz2_617_ohne_verbraucher`, `abs5_617_beispiele`, `p617_nur_bei_inlaendischem_sitz`):** Wirksamkeit nur für entstandene Streitigkeiten, eigenhändig unterzeichnetes Dokument ohne andere Vereinbarungen, Rechtsbelehrung vor Abschluss, Sitz festgelegt, Zusammentreten an anderem Ort, Beachtung bei fehlendem Bezug zum Sitzstaat nur auf Berufung des Verbrauchers.
* **Aufhebung (`aufhebung617_beispiele`, `frist617_beispiele`, `klageRechtzeitig617_beispiele`):** Zusätzliche Gründe (zwingende Vorschriften, § 530 Abs 1 Z 6 und 7, fehlende Rechtsbelehrung) führen zur Aufhebung des ganzen Schiedsspruchs; für den Grund aus § 530 Z 6 und 7 gilt die Frist der Wiederaufnahme.
* **Zuständigkeit und Verfahren (`gericht617_beispiele`, `ogh617_beispiele`, `abs9_abs10_abs11_617_beispiele`, `oeffentlichkeit617_wie_616`):** Landesgericht nach Vereinbarung oder am Sitz, sonst Handelsgericht Wien; Handelssache; Verfahrensrecht; Ausschluss der Öffentlichkeit gleich wie in § 616 Abs 2.
* **Arbeitsrechtssachen (`p618_verweis_beispiele`, `p618_gerichte_beispiele`, `p618_verfahren_senat_beispiele`):** Absätze 2 bis 8, 10 und 11 des § 617 sinngemäß; Ersetzung der Gerichte durch die Arbeits- und Sozialgerichte; Verfahren nach dem Arbeits- und Sozialgerichtsgesetz; Senat des Obersten Gerichtshofs nach §§ 10 ff ASGG.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss); ‚nur‘ ist notwendige Bedingung; Anforderungen ohne genannte Rechtsfolge (‚müssen‘, ‚darf nicht‘, ‚ist zu erteilen‘) sind Befunde `Einhaltung617`; Wertungen ohne Voreinstellung.
* Unternehmer und Verbraucher: § 1 KSchG (`KSchG.Geltungsbereich.istUnternehmer`); ‚Verbraucher‘ ist, wer nicht Unternehmer ist; für ausländische Rechtsträger kommt die Analogie des RS0129264 als Eingabe hinzu.
* ‚Zwischen einem Unternehmer und einem Verbraucher‘ heißt: unter den Parteien ist mindestens ein Unternehmer und mindestens ein Verbraucher.
* Abs 3: Die Rechtsbelehrung muss schriftlich und vor Abschluss erteilt sein; beides ist Voraussetzung für `erfuellt`.
* Abs 5: ‚weder bei Abschluss noch zu dem Zeitpunkt, zu dem eine Klage anhängig gemacht wird‘ heißt: der Bezug fehlt zu beiden Zeitpunkten.
* Abs 6 Z 2: Gerechnet werden die Gründe Z 6 und 7 des § 530 Abs 1 (`grundeZ6Z7_530`); die Z 1 bis 5 stehen in § 611 Abs 2 Z 6.
* Abs 8 Satz 1: ‚bezeichnet oder … vereinbart‘ sind eine einzige Alternative (`landesgerichtBezeichnetOderNachJNVereinbart`); gerechnet wird, welches Gericht zuständig ist, nicht welches im Einzelfall.
* § 618: ‚Arbeitsrechtssache nach § 50 Abs 1 ASGG‘ ist eine Wertung ohne Voreinstellung; die Absatzliste ist 2 bis 8, 10 und 11.
* Rechtssätze zu den §§ 617 und 618: Alle fünf zu § 617 gelesen; zu § 618 gibt es keinen Treffer.

## Mutationstest

Lauf am 19. Dezember 2026 (`-j 2`, Verzeichnis `~/scratch/mut/z17/`); Nachlauf nach der letzten Änderung des Moduls (neuer Satz für Beteiligung nur von Verbrauchern): 150 Mutanten, 136 gültig, 122 getötet, 14 überlebt, 14 ungültig (Fehler in einer Definition). Im ersten Lauf überlebten zusätzlich acht Mutanten, die ‚ein Verbraucher beteiligt‘ und ‚zwischen Unternehmer und Verbraucher‘ vertauschten, weil kein Beispiel zwei Verbraucher ohne Unternehmer hatte; `nurVerbraucher617_beispiele` schließt die Lücke.

* **Überlebende (14):** Fünf sind gleichwertig: Vertauschte oder umgeklammerte Operanden der kommutativen und assoziativen `Wertung.und` und `Wertung.oder` (in Lean über alle Wertungen durch Fallunterscheidung bewiesen, Hilfsdatei außerhalb des Repos) (darunter die Vertauschung in den Faltungen von `verbraucherBeteiligt617` und `zwischenUnternehmerUndVerbraucher617`). Neun stehen in den Testdaten: `unternehmerP` (das Feld für die ausländische Analogie ist für einen inländischen Unternehmer ohne Wirkung), `lageAbs6Muster` und `lage611Muster` (einzelne Felder einer Lage ohne Grund; jeder Grund verlangt mehrere Voraussetzungen, `nein` mit `offen` ergibt `nein`) und `zustaendigkeitMuster` (statt Unternehmer und Verbraucher zwei Verbraucher oder nur ein Verbraucher: gleiche Zuständigkeit, weil der Verbraucher genügt).
* **Sätze ohne brechenden Mutanten (3/20):** `frist617_beispiele` und `klageRechtzeitig617_beispiele` (ihre Definitionen haben keinen gültigen Werkzeug-Mutanten; drei Handmutanten brechen sie) und `p617_nur_bei_inlaendischem_sitz` (prüft `bestimmungAnzuwenden577` aus einem anderen Modul; ein Mutant in diesem Modul kann ihn nicht brechen).
* **Definitionen ohne Killer:** keine.
* **Definitionen ohne gültigen Werkzeug-Mutanten:** `istUnternehmer617`, `fristFuerGrund617`, `klageRechtzeitig617`; abgedeckt durch vier Handmutanten (eigenes Skript außerhalb des Repos, kein Protokoll im Repository): Ergebnisse vertauscht, `notwendigeBedingung` gegen `folgeWenn`, Fristen um einen Tag verschoben, `Wertung.nicht` entfernt; alle gültig und von mindestens einem Satz getötet.

* **Nachlauf nach der Review-Änderung (19. Dezember 2026, `--def zusammentretenAnAnderemOrt617`, `-j 2`):** 10 Mutanten, 9 gültig, 8 getötet, 1 überlebt, 1 ungültig. Der Überlebende vertauscht die Operanden von `Wertung.oder` (gleichwertig, kommutativ). Neuer Satz `abs4_satz2_617_ohne_verbraucher` (Parteien als Eingabe).

## Nicht modelliert

Nicht abgebildet sind die Rollen der Parteien in Arbeitsrechtssachen (§ 618), die Rechtsfolge eines Verstoßes gegen § 617 Abs 2 bis 4 und der Inhalt der Rechtsbelehrung nach Abs 3. Alle Stellen der §§ 617 und 618 sind modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 617, 618 ZPO, OGH RS0142717, RS0142718, RS0129262, RS0129264, RS0129263 | `verbraucher617_beispiele`, `verbraucherBeteiligt617_andere_unerheblich`, `abs1_617_beispiele`, `abs2_617_beispiele`, `abs3_abs4_617_beispiele`, `abs4_satz2_617_beispiele`, `abs4_satz2_617_lesarten_gehen_auseinander`, `abs4_satz2_617_ohne_verbraucher`, `abs5_617_beispiele`, `aufhebung617_beispiele`, `frist617_beispiele`, `klageRechtzeitig617_beispiele`, `gericht617_beispiele`, `ogh617_beispiele`, `abs9_abs10_abs11_617_beispiele`, `oeffentlichkeit617_wie_616`, `p618_verweis_beispiele`, `p618_gerichte_beispiele`, `p618_verfahren_senat_beispiele`, `p617_nur_bei_inlaendischem_sitz`

namespace AustrianLawLean.ZPO.Verbrauchersachen617

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.KSchG.Geltungsbereich (Partei istUnternehmer)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.Schiedsverfahren577 (Sitz577 bestimmungAnzuwenden577)
open AustrianLawLean.ZPO.NichtigkeitWiederaufnahme529 (Lage530 grundeZ6Z7_530)
open AustrianLawLean.ZPO.RechtsbehelfGegenSchiedsspruch611 (Aufhebung611 Aufhebungslage611 Lesart611Z1 Fristart611 aufhebung611 klageRechtzeitig611)
open AustrianLawLean.ZPO.AuslaendischeSchiedssprueche614 (Verfahren615 oeffentlichkeitAusschliessbar616)

/-! ## Verbraucher und Unternehmer (§ 617) -/

/-- Eine an der Schiedsvereinbarung beteiligte Partei: die Merkmale des § 1 KSchG (der Verbraucherbegriff richtet sich nach dem KSchG, OGH RS0142718, auch bei ausländischem Wohnsitz oder Sitz) und die Frage, ob ein ausländischer Rechtsträger wegen seiner Ausgestaltung in Analogie zu § 2 UGB als Unternehmer zu qualifizieren ist (OGH RS0129264). -/
structure Beteiligter617 where
  /-- Die Merkmale der Partei nach § 1 KSchG. -/
  partei : Partei
  /-- Ein im Ausland wohnhafter oder ansässiger Rechtsträger ist nach Ausgestaltung und Ähnlichkeit zu den vom österreichischen Gesetzgeber als Unternehmer eingestuften juristischen Personen in Analogie zu § 2 UGB als Unternehmer zu qualifizieren (OGH RS0129264). -/
  auslaendischAnalogUnternehmerUGB : Wertung

/-- **Rechtsprechung zu § 617 (OGH RS0142718, RS0129264):** Ob die Partei Verbraucher ist: Unternehmer nach § 1 KSchG ist nie Verbraucher (`nein`); sonst `ja`, außer die Analogie zu § 2 UGB für ausländische Rechtsträger greift (`nein`) oder ist offen (`offen`).
    * Keine Stelle des Gesetzes; Rechtssätze zu § 617. -/
def istVerbraucher617 (b : Beteiligter617) : Wertung :=
  if istUnternehmer b.partei then .nein else Wertung.nicht b.auslaendischAnalogUnternehmerUGB

/-- Ob die Partei Unternehmer ist (Gegenstück zu `istVerbraucher617`). -/
def istUnternehmer617 (b : Beteiligter617) : Wertung :=
  Wertung.nicht (istVerbraucher617 b)

/-- Ob unter den Parteien ein Verbraucher ist (`ja`, wenn eine Partei Verbraucher ist; `offen`, wenn keine feststeht, aber eine offen ist). Nach OGH RS0142717 kommt es nicht darauf an, ob die anderen Parteien Verbraucher oder Unternehmer sind.
    * Keine Stelle des Gesetzes; Baustein. -/
def verbraucherBeteiligt617 (ps : List Beteiligter617) : Wertung :=
  ps.foldl (fun acc b => Wertung.oder acc (istVerbraucher617 b)) .nein

/-- Ob die Vereinbarung ‚zwischen einem Unternehmer und einem Verbraucher‘ geschlossen ist: ein Unternehmer und ein Verbraucher unter den Parteien (Annahme: bei mehr als zwei Parteien genügt, dass beide Gruppen vertreten sind).
    * Keine Stelle des Gesetzes; Baustein. -/
def zwischenUnternehmerUndVerbraucher617 (ps : List Beteiligter617) : Wertung :=
  Wertung.und (verbraucherBeteiligt617 ps)
    (ps.foldl (fun acc b => Wertung.oder acc (istUnternehmer617 b)) .nein)

/-- Der Befund zu einer Anforderung des § 617, die der Text mit ‚müssen‘ oder ‚darf nicht‘ ohne Rechtsfolge aufstellt. -/
inductive Einhaltung617 where
  /-- Die Anforderung ist erfüllt. -/
  | erfuellt
  /-- Die Anforderung ist verletzt (die Rechtsfolge nennt der Text nicht). -/
  | verletzt
  /-- Die Anforderung gilt nicht (anderer Fall als der geregelte). -/
  | nichtAnwendbar
  /-- Ob sie gilt oder erfüllt ist, hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Befund zu einer Anforderung mit Anwendungsvoraussetzung `anwendbar` und Erfüllungsbedingung `erfuellt`: `nichtAnwendbar`, wenn die Voraussetzung nicht zutrifft; sonst `erfuellt` oder `verletzt`; `offen`, wenn die Voraussetzung oder die Erfüllung offen ist und das Ergebnis davon abhängt.
    * Keine Stelle des Gesetzes; Baustein. -/
def einhaltung617 (anwendbar erfuellt : Wertung) : Einhaltung617 :=
  match anwendbar, erfuellt with
  | .nein, _ => .nichtAnwendbar
  | .ja, .ja => .erfuellt
  | .ja, .nein => .verletzt
  | _, _ => .offen

/-! ## Wirksamkeit und Form der Schiedsvereinbarung (§ 617 Abs 1 bis 5) -/

/-- **§ 617 Abs 1:** Schiedsvereinbarungen zwischen einem Unternehmer und einem Verbraucher können wirksam nur für bereits entstandene Streitigkeiten abgeschlossen werden: Ist die Vereinbarung zwischen Unternehmer und Verbraucher geschlossen und die Streitigkeit noch nicht entstanden, ist die wirksame Vereinbarung `ausgeschlossen` (‚nur‘); sonst regelt der Absatz nichts (‚nicht geregelt‘: eine bereits entstandene Streitigkeit macht die Vereinbarung nicht allein wirksam); `offen`, wenn die Anwendbarkeit offen ist.
    * @key p617/abs1 -/
def wirksamAbgeschlossen617 (ps : List Beteiligter617) (streitigkeitBereitsEntstanden : Bool) : Ausgang :=
  ausschlussWenn (Wertung.und (zwischenUnternehmerUndVerbraucher617 ps) (Wertung.ofBool (!streitigkeitBereitsEntstanden)))

/-- **§ 617 Abs 2 Satz 1:** Schiedsvereinbarungen, an denen ein Verbraucher beteiligt ist, müssen in einem von diesem eigenhändig unterzeichneten Dokument enthalten sein: Der Befund ist `erfuellt`, wenn ein Verbraucher beteiligt ist und das Dokument von ihm eigenhändig unterzeichnet ist, `verletzt`, wenn nicht; die Rechtsfolge eines Verstoßes nennt der Text nicht (siehe Spannungen).
    * @key p617/abs2/satz1 -/
def eigenhaendigUnterzeichnet617 (ps : List Beteiligter617) (vomVerbraucherEigenhaendigUnterzeichnet : Bool) : Einhaltung617 :=
  einhaltung617 (verbraucherBeteiligt617 ps) (Wertung.ofBool vomVerbraucherEigenhaendigUnterzeichnet)

/-- **§ 617 Abs 2 Satz 2:** Andere Vereinbarungen als solche, die sich auf das Schiedsverfahren beziehen, darf das Dokument nicht enthalten: `erfuellt`, wenn ein Verbraucher beteiligt ist und das Dokument keine anderen Vereinbarungen enthält; `verletzt`, wenn es welche enthält.
    * @key p617/abs2/satz2 -/
def keineAnderenVereinbarungen617 (ps : List Beteiligter617) (enthaeltAndereVereinbarungen : Bool) : Einhaltung617 :=
  einhaltung617 (verbraucherBeteiligt617 ps) (Wertung.ofBool (!enthaeltAndereVereinbarungen))

/-- **§ 617 Abs 3:** Bei Schiedsvereinbarungen zwischen einem Unternehmer und einem Verbraucher ist dem Verbraucher vor Abschluss der Schiedsvereinbarung eine schriftliche Rechtsbelehrung über die wesentlichen Unterschiede zwischen einem Schiedsverfahren und einem Gerichtsverfahren zu erteilen: `erfuellt`, wenn sie schriftlich und vor Abschluss erteilt wurde; sonst `verletzt`; die Rechtsfolge nennt Abs 7 (Aufhebung des Schiedsspruchs).
    * @key p617/abs3 -/
def rechtsbelehrung617 (ps : List Beteiligter617) (schriftlichErteilt vorAbschlussErteilt : Bool) : Einhaltung617 :=
  einhaltung617 (zwischenUnternehmerUndVerbraucher617 ps) (Wertung.ofBool (schriftlichErteilt && vorAbschlussErteilt))

/-- **§ 617 Abs 4 Satz 1:** In Schiedsvereinbarungen zwischen Unternehmern und Verbrauchern muss der Sitz des Schiedsgerichts festgelegt werden: `erfuellt`, wenn der Sitz festgelegt ist, `verletzt`, wenn nicht.
    * @key p617/abs4/satz1 -/
def sitzFestgelegt617 (ps : List Beteiligter617) (sitzInDerVereinbarungFestgelegt : Bool) : Einhaltung617 :=
  einhaltung617 (zwischenUnternehmerUndVerbraucher617 ps) (Wertung.ofBool sitzInDerVereinbarungFestgelegt)

/-- Lesarten zu Abs 4 Satz 2: Die zweite Alternative (erhebliche Schwierigkeiten) betrifft dem Wortlaut nach die Beweisaufnahme (‚der Beweisaufnahme am Sitz … entgegenstehen‘); sie rechtfertigt entweder nur das Zusammentreten zur Beweisaufnahme oder (weite Lesart) auch das zur mündlichen Verhandlung. -/
inductive Lesart617Abs4 where
  /-- Die Schwierigkeiten der Beweisaufnahme rechtfertigen nur das Zusammentreten zur Beweisaufnahme. -/
  | schwierigkeitenNurFuerBeweisaufnahme
  /-- Die Schwierigkeiten rechtfertigen das Zusammentreten zu beiden Zwecken. -/
  | schwierigkeitenFuerBeides
  deriving DecidableEq, Repr

/-- Der Zweck des Zusammentretens an einem anderen Ort. -/
inductive Zweck617 where
  | muendlicheVerhandlung
  | beweisaufnahme
  deriving DecidableEq, Repr

/-- **§ 617 Abs 4 Satz 2:** Das Schiedsgericht darf zur mündlichen Verhandlung und zur Beweisaufnahme nur dann an einem anderen Ort zusammentreten, wenn der Verbraucher dem zugestimmt hat oder der Beweisaufnahme am Sitz des Schiedsgerichts erhebliche Schwierigkeiten entgegenstehen: ohne Zustimmung und (nach der Lesart) ohne Rechtfertigung durch Schwierigkeiten `ausgeschlossen` (‚nur dann‘); sonst ‚nicht geregelt‘ (die Bedingung ist notwendig, nicht hinreichend); `offen`, wo die Schwierigkeiten offen sind und es auf sie ankommt. Satz 2 steht im Zusammenhang des Satzes 1 (Schiedsvereinbarungen zwischen Unternehmern und Verbrauchern) und nennt ‚den Verbraucher‘: Ohne Verbraucherbeteiligung und ohne Unternehmer-Verbraucher-Vereinbarung (`ps`) regelt er nichts (‚nicht geregelt‘); ist diese Eigenschaft offen, bleibt das Ergebnis `offen`, soweit es nicht ohnehin ‚nicht geregelt‘ ist.
    * @key p617/abs4/satz2 -/
def zusammentretenAnAnderemOrt617 (ps : List Beteiligter617) (l : Lesart617Abs4) (z : Zweck617) (verbraucherHatZugestimmt : Bool)
    (erheblicheSchwierigkeitenDerBeweisaufnahmeAmSitz : Wertung) : Ausgang :=
  let schwierigkeiten : Wertung :=
    match l, z with
    | .schwierigkeitenNurFuerBeweisaufnahme, .muendlicheVerhandlung => .nein
    | _, _ => erheblicheSchwierigkeitenDerBeweisaufnahmeAmSitz
  let ergebnis := notwendigeBedingung (Wertung.oder (Wertung.ofBool verbraucherHatZugestimmt) schwierigkeiten)
  match zwischenUnternehmerUndVerbraucher617 ps with
  | .ja => ergebnis
  | .nein => .nichtGeregelt
  | .offen => if ergebnis = .nichtGeregelt then .nichtGeregelt else .offen

/-- **§ 617 Abs 5:** Wurde die Schiedsvereinbarung zwischen einem Unternehmer und einem Verbraucher geschlossen, und hat der Verbraucher weder bei Abschluss noch zu dem Zeitpunkt, zu dem eine Klage anhängig gemacht wird, seinen Wohnsitz, gewöhnlichen Aufenthalt oder Beschäftigungsort in dem Staat, in welchem das Schiedsgericht seinen Sitz hat, so ist die Schiedsvereinbarung nur zu beachten, wenn sich der Verbraucher darauf beruft: Fehlt der Bezug zu beiden Zeitpunkten und beruft sich der Verbraucher nicht, ist die Beachtung `ausgeschlossen` (‚nur‘); sonst ‚nicht geregelt‘; `offen`, wo die Anwendbarkeit offen ist.
    * @key p617/abs5 -/
def schiedsvereinbarungZuBeachten617 (ps : List Beteiligter617) (bezugZumSitzstaatBeiAbschluss bezugZumSitzstaatBeiKlage verbraucherBeruftSichDarauf : Bool) : Ausgang :=
  ausschlussWenn
    (Wertung.und (zwischenUnternehmerUndVerbraucher617 ps)
      (Wertung.ofBool (!bezugZumSitzstaatBeiAbschluss && !bezugZumSitzstaatBeiKlage && !verbraucherBeruftSichDarauf)))

/-! ## Aufhebungsgründe in Verbrauchersachen (§ 617 Abs 6 und 7) -/

/-- Die zusätzlichen Gründe der Abs 6 und 7. -/
inductive Grund617 where
  /-- Abs 6 Z 1: Verstoß gegen zwingende Rechtsvorschriften, deren Anwendung durch Rechtswahl nicht abbedungen werden könnte. -/
  | abs6z1
  /-- Abs 6 Z 2: Die Voraussetzungen des § 530 Abs 1 Z 6 und 7 sind gegeben. -/
  | abs6z2
  /-- Abs 7: Die schriftliche Rechtsbelehrung nach Abs 3 wurde nicht erteilt. -/
  | abs7
  deriving DecidableEq, Repr

/-- Die Lage für die zusätzlichen Gründe: die beteiligten Parteien und die Merkmale der Gründe. -/
structure Verbraucherlage617 where
  /-- Die Parteien des Schiedsverfahrens (Abs 6, Abs 7). -/
  parteien : List Beteiligter617
  /-- Abs 6 Z 1: Es wurde gegen zwingende Rechtsvorschriften verstoßen, deren Anwendung auch bei Auslandsberührung durch Rechtswahl nicht abbedungen werden könnte. -/
  z1ZwingendeRechtsvorschriftVerletzt : Wertung
  /-- Abs 6 Z 2: Die Lage nach § 530 (nur Z 6 und 7 zählen). -/
  z2LageNach530 : Lage530
  /-- Abs 7: Das Schiedsverfahren hat zwischen Unternehmer und Verbraucher stattgefunden und die schriftliche Rechtsbelehrung nach Abs 3 wurde nicht erteilt. -/
  rechtsbelehrungNachAbs3Erteilt : Bool

/-- **§ 617 Abs 6 Satz 1 und Z 1 und 2, Abs 7:** Ob ein zusätzlicher Aufhebungsgrund vorliegt (`ja`): Abs 6 Z 1 (zwingende Vorschriften verletzt), Abs 6 Z 2 (die Voraussetzungen des § 530 Abs 1 Z 6 oder 7) bei Verbraucherbeteiligung, Abs 7 (Rechtsbelehrung nicht erteilt) bei einem Schiedsverfahren zwischen Unternehmer und Verbraucher; `offen`, wenn ein Grund offen ist und keiner feststeht.
    * @key p617/abs6/satz1
    * @key p617/abs6/z1
    * @key p617/abs6/z2
    * @key p617/abs7 -/
def zusaetzlicherAufhebungsgrund617 (v : Verbraucherlage617) : Wertung :=
  let beteiligt := verbraucherBeteiligt617 v.parteien
  Wertung.oder (Wertung.und beteiligt v.z1ZwingendeRechtsvorschriftVerletzt)
    (Wertung.oder (Wertung.und beteiligt (grundeZ6Z7_530 v.z2LageNach530))
      (Wertung.und (zwischenUnternehmerUndVerbraucher617 v.parteien) (Wertung.ofBool (!v.rechtsbelehrungNachAbs3Erteilt))))

/-- **§ 617 Abs 6 und 7 zusammen mit § 611 Abs 2:** Ob der Schiedsspruch aufzuheben ist: ein zusätzlicher Grund führt zur Aufhebung des ganzen Schiedsspruchs (`ganz`); steht keiner fest, gilt das Ergebnis nach § 611 Abs 2; ist ein zusätzlicher Grund offen, bleibt das Ergebnis `offen`, wenn nach § 611 nicht ohnehin ganz aufzuheben ist.
    * Keine eigene Stelle: verbindet die Absätze 6 und 7 mit § 611 Abs 2. -/
def aufhebungInVerbrauchersachen617 (l : Lesart611Z1) (a : Aufhebungslage611) (v : Verbraucherlage617) : Aufhebung611 :=
  match zusaetzlicherAufhebungsgrund617 v with
  | .ja => .ganz
  | .nein => aufhebung611 l a
  | .offen => if aufhebung611 l a = .ganz then .ganz else .offen

/-- **§ 617 Abs 6 Z 2 Satz 2:** Im Fall des Abs 6 Z 2 ist die Frist für die Aufhebungsklage nach den Bestimmungen über die Wiederaufnahmsklage zu beurteilen: für diesen Grund gilt die Frist nach Wiederaufnahme (zweites Argument), für die anderen Gründe die Dreimonatsfrist des § 611 Abs 4 (erstes Argument).
    * Teil der Stelle p617/abs6/z2 (Schlüssel an `zusaetzlicherAufhebungsgrund617`). -/
def fristFuerGrund617 (g : Grund617) (dreiMonate wiederaufnahme : Fristart611) : Fristart611 :=
  match g with
  | .abs6z2 => wiederaufnahme
  | _ => dreiMonate

/-- Ob die Aufhebungsklage rechtzeitig ist, wenn sie auf den Grund `g` gestützt wird: die Frist nach `fristFuerGrund617`, gerechnet nach § 611 Abs 4.
    * Keine eigene Stelle: verbindet Abs 6 Z 2 mit § 611 Abs 4. -/
def klageRechtzeitig617 (k : Fristkalender) (g : Grund617) (dreiMonate wiederaufnahme : Fristart611) (klageAm : Tag) : Wertung :=
  klageRechtzeitig611 k (fristFuerGrund617 g dreiMonate wiederaufnahme) klageAm

/-! ## Zuständigkeit und Verfahren (§ 617 Abs 8 bis 11) -/

/-- Das nach Abs 8 zuständige Gericht erster Instanz. -/
inductive Gericht617 where
  /-- Das in der Schiedsvereinbarung bezeichnete oder nach § 104 JN vereinbarte Landesgericht. -/
  | landesgerichtNachVereinbarung
  /-- Das Landesgericht, in dessen Sprengel der Sitz des Schiedsgerichts liegt. -/
  | landesgerichtAmSitz
  /-- Das Handelsgericht Wien (Abs 8 Satz 2). -/
  | handelsgerichtWien
  /-- Abs 8 regelt die Zuständigkeit nicht (‚nicht geregelt‘). -/
  | nichtGeregelt
  /-- Die Zuständigkeit hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Lage für die Zuständigkeit nach Abs 8. -/
structure Zustaendigkeitslage617 where
  /-- Die Parteien des Schiedsverfahrens. -/
  parteien : List Beteiligter617
  /-- Das Verfahren (Aufhebungsklage, Feststellungsklage, Verfahren des dritten Titels). -/
  verfahren : Verfahren615
  /-- Ein Landesgericht ist in der Schiedsvereinbarung bezeichnet oder dessen Zuständigkeit nach § 104 JN vereinbart. -/
  landesgerichtBezeichnetOderNachJNVereinbart : Bool
  /-- Der Sitz des Schiedsgerichts. -/
  sitz : Sitz577

/-- **§ 617 Abs 8:** In Schiedsverfahren, in denen ein Verbraucher Partei ist, ist für die Aufhebungs- und die Feststellungsklage sowie für Verfahren des dritten Titels in erster Instanz ohne Rücksicht auf den Streitwert das Landesgericht zuständig, das in der Schiedsvereinbarung bezeichnet oder dessen Zuständigkeit nach § 104 JN vereinbart wurde oder, wenn das fehlt, in dessen Sprengel der Sitz des Schiedsgerichts liegt (Satz 1); ist auch der Sitz noch nicht bestimmt oder liegt er im Fall des § 612 nicht in Österreich, ist das Handelsgericht Wien zuständig (Satz 2). `nichtGeregelt`, wenn kein Verbraucher Partei ist, das Verfahren keines der drei ist oder der Sitz im Ausland außerhalb des Falls des § 612 liegt; `offen`, wenn die Verbraucherstellung offen ist.
    * @key p617/abs8/satz1
    * @key p617/abs8/satz2 -/
def gericht617 (z : Zustaendigkeitslage617) : Gericht617 :=
  let ergebnis : Gericht617 :=
    if z.verfahren = .sonstiges then .nichtGeregelt
    else if z.landesgerichtBezeichnetOderNachJNVereinbart then .landesgerichtNachVereinbarung
    else match z.sitz with
      | .inOesterreich => .landesgerichtAmSitz
      | .nochNichtBestimmt => .handelsgerichtWien
      | .nichtInOesterreich => if z.verfahren = .feststellungsklage then .handelsgerichtWien else .nichtGeregelt
  match verbraucherBeteiligt617 z.parteien with
  | .ja => ergebnis
  | .nein => .nichtGeregelt
  | .offen => if ergebnis = .nichtGeregelt then .nichtGeregelt else .offen

/-- **§ 617 Abs 8 mit § 615 und OGH RS0142717:** Der Oberste Gerichtshof ist nach § 617 Abs 8 unzuständig, wenn an dem Schiedsverfahren ein Verbraucher beteiligt ist, unabhängig davon, ob die anderen Parteien Verbraucher oder Unternehmer sind: `ausgeschlossen` bei Verbraucherbeteiligung und einem der drei Verfahren des § 615; sonst ‚nicht geregelt‘; `offen`, wenn die Beteiligung offen ist.
    * Keine Stelle des Gesetzes; Rechtssatz zu § 617 Abs 8. -/
def oghUnzustaendig617 (ps : List Beteiligter617) (v : Verfahren615) : Ausgang :=
  if v = .sonstiges then .nichtGeregelt else ausschlussWenn (verbraucherBeteiligt617 ps)

/-- Die Gerichtsbarkeit, in der das Landesgericht entscheidet (Abs 9). -/
inductive Gerichtsbarkeit617 where
  /-- Die Gerichtsbarkeit in bürgerlichen Rechtssachen. -/
  | buergerlicheRechtssachen
  /-- Die Gerichtsbarkeit in Handelssachen; in Wien das Handelsgericht Wien. -/
  | handelssachen
  /-- Ob eine Handelssache vorliegt, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 617 Abs 9:** Ist die dem Schiedsspruch zugrundeliegende Rechtsstreitigkeit eine Handelssache im Sinn des § 51 JN, so entscheidet das Landesgericht in Ausübung der Gerichtsbarkeit in Handelssachen, in Wien das Handelsgericht Wien: `handelssachen` bei einer Handelssache, sonst die Gerichtsbarkeit in bürgerlichen Rechtssachen (Abs 8 Satz 1).
    * @key p617/abs9 -/
def gerichtsbarkeit617 (handelssache : Wertung) : Gerichtsbarkeit617 :=
  match handelssache with
  | .ja => .handelssachen
  | .nein => .buergerlicheRechtssachen
  | .offen => .offen

/-- Das nach Abs 10 maßgebende Verfahrensrecht. -/
inductive Verfahrensrecht617 where
  /-- Die Bestimmungen der Zivilprozessordnung (‚dieses Gesetzes‘). -/
  | zpo
  /-- Die allgemeinen Bestimmungen des Außerstreitgesetzes. -/
  | aussStrGAllgemein
  /-- Abs 10 regelt das Verfahrensrecht nicht (‚nicht geregelt‘). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 617 Abs 10:** Das Verfahren über die Aufhebungs- und die Feststellungsklage richtet sich nach den Bestimmungen der ZPO, das Verfahren in Angelegenheiten des dritten Titels nach den allgemeinen Bestimmungen des Außerstreitgesetzes.
    * @key p617/abs10 -/
def verfahrensrecht617 : Verfahren615 → Verfahrensrecht617
  | .aufhebungsklage => .zpo
  | .feststellungsklage => .zpo
  | .angelegenheitDrittenTitels => .aussStrGAllgemein
  | .sonstiges => .nichtGeregelt

/-- **§ 617 Abs 11:** Auf Antrag einer Partei kann die Öffentlichkeit auch ausgeschlossen werden, wenn ein berechtigtes Interesse daran dargetan wird: wie § 616 Abs 2 (`oeffentlichkeitAusschliessbar616`).
    * @key p617/abs11 -/
def oeffentlichkeitAusschliessbar617 (antragEinerPartei : Bool) (berechtigtesInteresseDargetan : Wertung) : Ausgang :=
  oeffentlichkeitAusschliessbar616 antragEinerPartei berechtigtesInteresseDargetan

/-! ## Arbeitsrechtssachen (§ 618) -/

/-- **§ 618 Satz 1 (Verweis):** Für Schiedsverfahren in Arbeitsrechtssachen nach § 50 Abs 1 ASGG gilt § 617 Abs 2 bis 8 und 10 und 11 sinngemäß: `besteht` für die genannten Absätze (2 bis 8, 10, 11) in einer Arbeitsrechtssache; für die nicht genannten (1 und 9) ‚nicht geregelt‘ (kein Umkehrschluss); `offen`, wenn die Arbeitsrechtssache offen ist und der Absatz genannt ist.
    * @key p618/t1/satz1 -/
def absatzSinngemaessAnzuwenden618 (arbeitsrechtssache : Wertung) (absatz : Nat) : Ausgang :=
  if (2 ≤ absatz && absatz ≤ 8) || absatz == 10 || absatz == 11 then folgeWenn arbeitsrechtssache else .nichtGeregelt

/-- Das nach § 618 zuständige Gericht erster Instanz: die Landesgerichte als Arbeits- und Sozialgerichte, in Wien das Arbeits- und Sozialgericht Wien. -/
inductive ArbeitsGericht618 where
  /-- Das in der Schiedsvereinbarung bezeichnete oder nach § 104 JN vereinbarte Landesgericht als Arbeits- und Sozialgericht. -/
  | landesgerichtAlsASGNachVereinbarung
  /-- Das Landesgericht als Arbeits- und Sozialgericht, in dessen Sprengel der Sitz des Schiedsgerichts liegt. -/
  | landesgerichtAlsASGAmSitz
  /-- Das Arbeits- und Sozialgericht Wien (an die Stelle des Handelsgerichts Wien). -/
  | arbeitsUndSozialgerichtWien
  /-- § 618 regelt die Zuständigkeit nicht (‚nicht geregelt‘). -/
  | nichtGeregelt
  /-- Die Zuständigkeit hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 618 Satz 1 (Ersetzung der Gerichte):** Bei der sinngemäßen Anwendung des § 617 Abs 8 treten an die Stelle der die Gerichtsbarkeit in bürgerlichen Rechtssachen ausübenden Landesgerichte die Landesgerichte als Arbeits- und Sozialgerichte, an die Stelle des Handelsgerichts Wien das Arbeits- und Sozialgericht Wien: Das Ergebnis nach `gericht617` wird entsprechend übersetzt.
    * Teil der Stelle p618/t1/satz1 (Schlüssel an `absatzSinngemaessAnzuwenden618`). -/
def arbeitsGericht618 (g : Gericht617) : ArbeitsGericht618 :=
  match g with
  | .landesgerichtNachVereinbarung => .landesgerichtAlsASGNachVereinbarung
  | .landesgerichtAmSitz => .landesgerichtAlsASGAmSitz
  | .handelsgerichtWien => .arbeitsUndSozialgerichtWien
  | .nichtGeregelt => .nichtGeregelt
  | .offen => .offen

/-- Das Verfahrensrecht in Arbeitsrechtssachen (§ 618 Satz 1 Halbsatz 2). -/
inductive ArbeitsVerfahrensrecht618 where
  /-- Die Bestimmungen des Arbeits- und Sozialgerichtsgesetzes. -/
  | asgg
  /-- § 618 regelt das Verfahrensrecht nicht (‚nicht geregelt‘). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 618 Satz 1 (Verfahren):** Das Verfahren über die Aufhebungs- und die Feststellungsklage richtet sich nach den Bestimmungen des Arbeits- und Sozialgerichtsgesetzes; für Verfahren des dritten Titels sagt der Halbsatz nichts (‚nicht geregelt‘; § 617 Abs 10 gilt sinngemäß).
    * Teil der Stelle p618/t1/satz1 (Schlüssel an `absatzSinngemaessAnzuwenden618`). -/
def arbeitsVerfahrensrecht618 : Verfahren615 → ArbeitsVerfahrensrecht618
  | .aufhebungsklage => .asgg
  | .feststellungsklage => .asgg
  | _ => .nichtGeregelt

/-- Die Zusammensetzung des Senats des Obersten Gerichtshofs (§ 618 Satz 2). -/
inductive Senat618 where
  /-- Ein nach den Grundsätzen der §§ 10 ff ASGG zusammengesetzter Senat. -/
  | nachGrundsaetzenParagraph10ffASGG
  /-- § 618 Satz 2 regelt die Zusammensetzung nicht (‚nicht geregelt‘). -/
  | nichtGeregelt
  /-- Ob eine Arbeitsrechtssache vorliegt, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 618 Satz 2:** Der Oberste Gerichtshof entscheidet durch einen nach den Grundsätzen der §§ 10 ff ASGG zusammengesetzten Senat: in Arbeitsrechtssachen (Satz 1), sonst regelt der Satz nichts (‚nicht geregelt‘).
    * @key p618/t1/satz2 -/
def oghSenat618 (arbeitsrechtssache : Wertung) : Senat618 :=
  match arbeitsrechtssache with
  | .ja => .nachGrundsaetzenParagraph10ffASGG
  | .nein => .nichtGeregelt
  | .offen => .offen

/-! ## Beispiele und Sätze -/

/-- Ein Unternehmer im Sinn des § 1 KSchG (Beispiel). -/
def unternehmerP : Beteiligter617 :=
  { partei := { dauerhafteOrganisation := true, geschaeftGehoertZumBetrieb := true }, auslaendischAnalogUnternehmerUGB := .nein }

/-- Ein Verbraucher im Sinn des § 1 KSchG (Beispiel). -/
def verbraucherP : Beteiligter617 :=
  { partei := {}, auslaendischAnalogUnternehmerUGB := .nein }

/-- Ein im Ausland ansässiger Rechtsträger, für den die Analogie zu § 2 UGB offen ist (RS0129264). -/
def auslaenderOffenP : Beteiligter617 :=
  { partei := {}, auslaendischAnalogUnternehmerUGB := .offen }

theorem verbraucher617_beispiele :
    istVerbraucher617 verbraucherP = .ja ∧ istVerbraucher617 unternehmerP = .nein ∧
    istVerbraucher617 { verbraucherP with auslaendischAnalogUnternehmerUGB := .ja } = .nein ∧
    istVerbraucher617 auslaenderOffenP = .offen ∧
    verbraucherBeteiligt617 [unternehmerP, verbraucherP] = .ja ∧
    verbraucherBeteiligt617 [unternehmerP, unternehmerP] = .nein ∧
    zwischenUnternehmerUndVerbraucher617 [unternehmerP, verbraucherP] = .ja ∧
    zwischenUnternehmerUndVerbraucher617 [verbraucherP, verbraucherP] = .nein ∧
    zwischenUnternehmerUndVerbraucher617 [unternehmerP, auslaenderOffenP] = .offen := by decide

/-- RS0142717: Es kommt nur darauf an, dass ein Verbraucher beteiligt ist, nicht auf die Eigenschaft der anderen Parteien. -/
theorem verbraucherBeteiligt617_andere_unerheblich :
    verbraucherBeteiligt617 [verbraucherP, verbraucherP] = .ja ∧
    verbraucherBeteiligt617 [verbraucherP, unternehmerP] = .ja := by decide

theorem abs1_617_beispiele :
    wirksamAbgeschlossen617 [unternehmerP, verbraucherP] false = .ausgeschlossen ∧
    wirksamAbgeschlossen617 [unternehmerP, verbraucherP] true = .nichtGeregelt ∧
    wirksamAbgeschlossen617 [unternehmerP, unternehmerP] false = .nichtGeregelt ∧
    wirksamAbgeschlossen617 [unternehmerP, auslaenderOffenP] false = .offen ∧
    wirksamAbgeschlossen617 [unternehmerP, auslaenderOffenP] true = .nichtGeregelt := by decide

theorem abs2_617_beispiele :
    eigenhaendigUnterzeichnet617 [unternehmerP, verbraucherP] true = .erfuellt ∧
    eigenhaendigUnterzeichnet617 [unternehmerP, verbraucherP] false = .verletzt ∧
    eigenhaendigUnterzeichnet617 [unternehmerP, unternehmerP] false = .nichtAnwendbar ∧
    eigenhaendigUnterzeichnet617 [auslaenderOffenP] false = .offen ∧
    keineAnderenVereinbarungen617 [verbraucherP, unternehmerP] false = .erfuellt ∧
    keineAnderenVereinbarungen617 [verbraucherP, unternehmerP] true = .verletzt ∧
    keineAnderenVereinbarungen617 [unternehmerP] true = .nichtAnwendbar := by decide

theorem abs3_abs4_617_beispiele :
    rechtsbelehrung617 [unternehmerP, verbraucherP] true true = .erfuellt ∧
    rechtsbelehrung617 [unternehmerP, verbraucherP] true false = .verletzt ∧
    rechtsbelehrung617 [unternehmerP, verbraucherP] false true = .verletzt ∧
    rechtsbelehrung617 [verbraucherP, verbraucherP] false false = .nichtAnwendbar ∧
    sitzFestgelegt617 [unternehmerP, verbraucherP] true = .erfuellt ∧
    sitzFestgelegt617 [unternehmerP, verbraucherP] false = .verletzt ∧
    sitzFestgelegt617 [unternehmerP, unternehmerP] false = .nichtAnwendbar := by decide

theorem abs4_satz2_617_beispiele :
    zusammentretenAnAnderemOrt617 [unternehmerP, verbraucherP] .schwierigkeitenFuerBeides .muendlicheVerhandlung false .nein = .ausgeschlossen ∧
    zusammentretenAnAnderemOrt617 [unternehmerP, verbraucherP] .schwierigkeitenFuerBeides .muendlicheVerhandlung true .nein = .nichtGeregelt ∧
    zusammentretenAnAnderemOrt617 [unternehmerP, verbraucherP] .schwierigkeitenFuerBeides .beweisaufnahme false .ja = .nichtGeregelt ∧
    zusammentretenAnAnderemOrt617 [unternehmerP, verbraucherP] .schwierigkeitenFuerBeides .beweisaufnahme false .offen = .offen ∧
    zusammentretenAnAnderemOrt617 [unternehmerP, verbraucherP] .schwierigkeitenFuerBeides .beweisaufnahme true .offen = .nichtGeregelt := by decide

/-- Die Lesarten zu Abs 4 Satz 2 gehen auseinander: Bei erheblichen Schwierigkeiten der Beweisaufnahme ohne Zustimmung des Verbrauchers ist das Zusammentreten zur mündlichen Verhandlung nach der engen Lesart ausgeschlossen, nach der weiten nicht. -/
theorem abs4_satz2_617_lesarten_gehen_auseinander :
    zusammentretenAnAnderemOrt617 [unternehmerP, verbraucherP] .schwierigkeitenNurFuerBeweisaufnahme .muendlicheVerhandlung false .ja = .ausgeschlossen ∧
    zusammentretenAnAnderemOrt617 [unternehmerP, verbraucherP] .schwierigkeitenFuerBeides .muendlicheVerhandlung false .ja = .nichtGeregelt ∧
    zusammentretenAnAnderemOrt617 [unternehmerP, verbraucherP] .schwierigkeitenNurFuerBeweisaufnahme .beweisaufnahme false .ja = .nichtGeregelt := by decide

/-- Abs 4 Satz 2 gilt nur im Zusammenhang von Schiedsvereinbarungen zwischen Unternehmern und Verbrauchern: Ohne Verbraucher (zwei Unternehmer, nur Verbraucher) ist es ‚nicht geregelt‘, auch ohne Zustimmung und ohne Schwierigkeiten; bei offener Eigenschaft einer Partei bleibt der sonst ausgeschlossene Fall `offen`. -/
theorem abs4_satz2_617_ohne_verbraucher :
    zusammentretenAnAnderemOrt617 [unternehmerP, unternehmerP] .schwierigkeitenFuerBeides .muendlicheVerhandlung false .nein = .nichtGeregelt ∧
    zusammentretenAnAnderemOrt617 [verbraucherP, verbraucherP] .schwierigkeitenFuerBeides .beweisaufnahme false .nein = .nichtGeregelt ∧
    zusammentretenAnAnderemOrt617 [unternehmerP, auslaenderOffenP] .schwierigkeitenFuerBeides .beweisaufnahme false .nein = .offen ∧
    zusammentretenAnAnderemOrt617 [unternehmerP, auslaenderOffenP] .schwierigkeitenFuerBeides .beweisaufnahme true .nein = .nichtGeregelt := by decide

theorem abs5_617_beispiele :
    schiedsvereinbarungZuBeachten617 [unternehmerP, verbraucherP] false false false = .ausgeschlossen ∧
    schiedsvereinbarungZuBeachten617 [unternehmerP, verbraucherP] false false true = .nichtGeregelt ∧
    schiedsvereinbarungZuBeachten617 [unternehmerP, verbraucherP] true false false = .nichtGeregelt ∧
    schiedsvereinbarungZuBeachten617 [unternehmerP, verbraucherP] false true false = .nichtGeregelt ∧
    schiedsvereinbarungZuBeachten617 [unternehmerP, unternehmerP] false false false = .nichtGeregelt ∧
    schiedsvereinbarungZuBeachten617 [unternehmerP, auslaenderOffenP] false false false = .offen := by decide

/-- Eine Lage ohne zusätzlichen Grund, Muster der Beispiele zu Abs 6 und 7. -/
def lageAbs6Muster : Verbraucherlage617 :=
  { parteien := [unternehmerP, verbraucherP], z1ZwingendeRechtsvorschriftVerletzt := .nein
    z2LageNach530 :=
      { sacheErledigt := true, z1UrkundeGefaelscht := .nein, z2FalscheBeweisaussage := .nein
        z2EntscheidungAufAussageGegruendet := .nein, z3StrafbareHandlungErwirkt := .nein
        z4AmtspflichtverletzungDesRichters := .nein, z5StrafurteilAufgehoben := .nein
        z6FruehereEntscheidungAufgefunden := .nein, z7NeueTatsachenOderBeweismittel := .nein
        ohneVerschuldenAusserstande := .nein }
    rechtsbelehrungNachAbs3Erteilt := true }

/-- Eine Lage ohne Aufhebungsgrund nach § 611 (Muster). -/
def lage611Muster : Aufhebungslage611 :=
  { z1KeineGueltigeSchiedsvereinbarung := .nein, z1ZustaendigkeitVerneintObwohlVorhanden := .nein
    z1ParteiNichtFaehig := .nein, einredeImSchiedsverfahrenRechtzeitigErhoben := .ja
    z2NichtGehoerigInKenntnisGesetzt := .nein, z2AngriffsOderVerteidigungsmittelNichtGeltendGemacht := .nein
    z3StreitigkeitNichtErfasst := .nein, z3GrenzenUeberschritten := .nein, z3MangelNurTrennbarerTeil := .nein
    z4BildungOderZusammensetzungWidersprichtBestimmung := .nein, z5VerfahrenWiderspricht := .nein
    z6LageNach530 := lageAbs6Muster.z2LageNach530, z7NichtSchiedsfaehig := .nein, z8SchiedsspruchWiderspricht := .nein }

theorem aufhebung617_beispiele :
    aufhebungInVerbrauchersachen617 .wortlaut lage611Muster lageAbs6Muster = .nichtGeregelt ∧
    aufhebungInVerbrauchersachen617 .wortlaut lage611Muster { lageAbs6Muster with z1ZwingendeRechtsvorschriftVerletzt := .ja } = .ganz ∧
    aufhebungInVerbrauchersachen617 .wortlaut lage611Muster { lageAbs6Muster with rechtsbelehrungNachAbs3Erteilt := false } = .ganz ∧
    aufhebungInVerbrauchersachen617 .wortlaut lage611Muster
      { lageAbs6Muster with z2LageNach530 := { lageAbs6Muster.z2LageNach530 with z7NeueTatsachenOderBeweismittel := .ja } } = .ganz ∧
    aufhebungInVerbrauchersachen617 .wortlaut lage611Muster
      { lageAbs6Muster with z2LageNach530 := { lageAbs6Muster.z2LageNach530 with z6FruehereEntscheidungAufgefunden := .ja } } = .ganz ∧
    aufhebungInVerbrauchersachen617 .wortlaut lage611Muster { lageAbs6Muster with parteien := [unternehmerP, unternehmerP], z1ZwingendeRechtsvorschriftVerletzt := .ja, rechtsbelehrungNachAbs3Erteilt := false } = .nichtGeregelt ∧
    aufhebungInVerbrauchersachen617 .wortlaut lage611Muster { lageAbs6Muster with z1ZwingendeRechtsvorschriftVerletzt := .offen } = .offen ∧
    aufhebungInVerbrauchersachen617 .wortlaut { lage611Muster with z5VerfahrenWiderspricht := .ja } { lageAbs6Muster with z1ZwingendeRechtsvorschriftVerletzt := .offen } = .ganz ∧
    aufhebungInVerbrauchersachen617 .wortlaut { lage611Muster with z5VerfahrenWiderspricht := .ja } lageAbs6Muster = .ganz := by decide

/-- Fristen: Z 2 des Abs 6 beurteilt die Frist nach der Wiederaufnahme (hier ein Beispiel: abgelaufene Dreimonatsfrist, aber Wiederaufnahmsfrist läuft), die anderen Gründe nach der Dreimonatsfrist. -/
theorem frist617_beispiele :
    fristFuerGrund617 .abs6z1 (.dreiMonate .schiedsspruch ⟨2026, 3, 10⟩ none) (.wiederaufnahmeZ6 .wortlaut (.z3Strafentscheidung (tagNr 2026 8 3)) (tagNr 2025 1 1)) =
      .dreiMonate .schiedsspruch ⟨2026, 3, 10⟩ none ∧
    fristFuerGrund617 .abs7 (.dreiMonate .schiedsspruch ⟨2026, 3, 10⟩ none) (.wiederaufnahmeZ6 .wortlaut (.z3Strafentscheidung (tagNr 2026 8 3)) (tagNr 2025 1 1)) =
      .dreiMonate .schiedsspruch ⟨2026, 3, 10⟩ none ∧
    fristFuerGrund617 .abs6z2 (.dreiMonate .schiedsspruch ⟨2026, 3, 10⟩ none) (.wiederaufnahmeZ6 .wortlaut (.z3Strafentscheidung (tagNr 2026 8 3)) (tagNr 2025 1 1)) =
      .wiederaufnahmeZ6 .wortlaut (.z3Strafentscheidung (tagNr 2026 8 3)) (tagNr 2025 1 1) := by decide

theorem klageRechtzeitig617_beispiele :
    klageRechtzeitig617 kalender2026 .abs7 (.dreiMonate .schiedsspruch ⟨2026, 3, 10⟩ none)
      (.wiederaufnahmeZ6 .wortlaut (.z3Strafentscheidung (tagNr 2026 8 3)) (tagNr 2025 1 1)) (tagNr 2026 8 5) = .nein ∧
    klageRechtzeitig617 kalender2026 .abs6z2 (.dreiMonate .schiedsspruch ⟨2026, 3, 10⟩ none)
      (.wiederaufnahmeZ6 .wortlaut (.z3Strafentscheidung (tagNr 2026 8 3)) (tagNr 2025 1 1)) (tagNr 2026 8 5) = .ja ∧
    klageRechtzeitig617 kalender2026 .abs7 (.dreiMonate .schiedsspruch ⟨2026, 3, 10⟩ none)
      (.wiederaufnahmeZ6 .wortlaut (.z3Strafentscheidung (tagNr 2026 8 3)) (tagNr 2025 1 1)) (tagNr 2026 6 10) = .ja := by decide

/-- Eine Zuständigkeitslage mit Verbraucher (Muster). -/
def zustaendigkeitMuster : Zustaendigkeitslage617 :=
  { parteien := [unternehmerP, verbraucherP], verfahren := .aufhebungsklage
    landesgerichtBezeichnetOderNachJNVereinbart := false, sitz := .inOesterreich }

theorem gericht617_beispiele :
    gericht617 zustaendigkeitMuster = .landesgerichtAmSitz ∧
    gericht617 { zustaendigkeitMuster with landesgerichtBezeichnetOderNachJNVereinbart := true } = .landesgerichtNachVereinbarung ∧
    gericht617 { zustaendigkeitMuster with sitz := .nochNichtBestimmt } = .handelsgerichtWien ∧
    gericht617 { zustaendigkeitMuster with sitz := .nichtInOesterreich, verfahren := .feststellungsklage } = .handelsgerichtWien ∧
    gericht617 { zustaendigkeitMuster with sitz := .nichtInOesterreich } = .nichtGeregelt ∧
    gericht617 { zustaendigkeitMuster with verfahren := .sonstiges } = .nichtGeregelt ∧
    gericht617 { zustaendigkeitMuster with parteien := [unternehmerP, unternehmerP] } = .nichtGeregelt ∧
    gericht617 { zustaendigkeitMuster with parteien := [unternehmerP, auslaenderOffenP] } = .offen ∧
    gericht617 { zustaendigkeitMuster with parteien := [unternehmerP, auslaenderOffenP], verfahren := .sonstiges } = .nichtGeregelt ∧
    gericht617 { zustaendigkeitMuster with verfahren := .angelegenheitDrittenTitels } = .landesgerichtAmSitz := by decide

theorem ogh617_beispiele :
    oghUnzustaendig617 [unternehmerP, verbraucherP] .aufhebungsklage = .ausgeschlossen ∧
    oghUnzustaendig617 [verbraucherP, verbraucherP] .feststellungsklage = .ausgeschlossen ∧
    oghUnzustaendig617 [unternehmerP, unternehmerP] .aufhebungsklage = .nichtGeregelt ∧
    oghUnzustaendig617 [unternehmerP, verbraucherP] .sonstiges = .nichtGeregelt ∧
    oghUnzustaendig617 [unternehmerP, auslaenderOffenP] .angelegenheitDrittenTitels = .offen := by decide

/-- Nur Verbraucher unter den Parteien: Abs 2, Abs 6 Z 1 und 2 und Abs 8 knüpfen an die Beteiligung eines Verbrauchers an, Abs 1, 3, 4, 5 und 7 verlangen einen Unternehmer und einen Verbraucher (‚zwischen‘); bei nur zwei Verbrauchern greifen diese nicht. -/
theorem nurVerbraucher617_beispiele :
    wirksamAbgeschlossen617 [verbraucherP, verbraucherP] false = .nichtGeregelt ∧
    eigenhaendigUnterzeichnet617 [verbraucherP, verbraucherP] false = .verletzt ∧
    keineAnderenVereinbarungen617 [verbraucherP, verbraucherP] true = .verletzt ∧
    sitzFestgelegt617 [verbraucherP, verbraucherP] false = .nichtAnwendbar ∧
    schiedsvereinbarungZuBeachten617 [verbraucherP, verbraucherP] false false false = .nichtGeregelt ∧
    zusaetzlicherAufhebungsgrund617 { lageAbs6Muster with parteien := [verbraucherP, verbraucherP], z1ZwingendeRechtsvorschriftVerletzt := .ja } = .ja ∧
    zusaetzlicherAufhebungsgrund617 { lageAbs6Muster with parteien := [verbraucherP, verbraucherP], z2LageNach530 := { lageAbs6Muster.z2LageNach530 with z7NeueTatsachenOderBeweismittel := .ja } } = .ja ∧
    zusaetzlicherAufhebungsgrund617 { lageAbs6Muster with parteien := [verbraucherP, verbraucherP], rechtsbelehrungNachAbs3Erteilt := false } = .nein ∧
    gericht617 { zustaendigkeitMuster with parteien := [verbraucherP, verbraucherP] } = .landesgerichtAmSitz := by decide

theorem abs9_abs10_abs11_617_beispiele :
    gerichtsbarkeit617 .ja = .handelssachen ∧ gerichtsbarkeit617 .nein = .buergerlicheRechtssachen ∧
    gerichtsbarkeit617 .offen = .offen ∧
    verfahrensrecht617 .aufhebungsklage = .zpo ∧ verfahrensrecht617 .feststellungsklage = .zpo ∧
    verfahrensrecht617 .angelegenheitDrittenTitels = .aussStrGAllgemein ∧ verfahrensrecht617 .sonstiges = .nichtGeregelt ∧
    oeffentlichkeitAusschliessbar617 true .ja = .besteht ∧ oeffentlichkeitAusschliessbar617 false .ja = .nichtGeregelt := by decide

/-- Abs 11 und § 616 Abs 2 sind gleich lautend und werden gleich gerechnet. -/
theorem oeffentlichkeit617_wie_616 (a : Bool) (w : Wertung) :
    oeffentlichkeitAusschliessbar617 a w = oeffentlichkeitAusschliessbar616 a w := rfl

theorem p618_verweis_beispiele :
    absatzSinngemaessAnzuwenden618 .ja 2 = .besteht ∧ absatzSinngemaessAnzuwenden618 .ja 8 = .besteht ∧
    absatzSinngemaessAnzuwenden618 .ja 10 = .besteht ∧ absatzSinngemaessAnzuwenden618 .ja 11 = .besteht ∧
    absatzSinngemaessAnzuwenden618 .ja 1 = .nichtGeregelt ∧ absatzSinngemaessAnzuwenden618 .ja 9 = .nichtGeregelt ∧
    absatzSinngemaessAnzuwenden618 .ja 12 = .nichtGeregelt ∧
    absatzSinngemaessAnzuwenden618 .nein 5 = .nichtGeregelt ∧ absatzSinngemaessAnzuwenden618 .offen 5 = .offen ∧
    absatzSinngemaessAnzuwenden618 .offen 9 = .nichtGeregelt := by decide

/-- Die Ersetzung der Gerichte nach § 618 ändert die Zuständigkeit nur in der Bezeichnung des Gerichts: Jedes Ergebnis nach § 617 Abs 8 hat ein Gegenstück, und `nichtGeregelt` bleibt `nichtGeregelt`. -/
theorem p618_gerichte_beispiele :
    arbeitsGericht618 .landesgerichtNachVereinbarung = .landesgerichtAlsASGNachVereinbarung ∧
    arbeitsGericht618 .landesgerichtAmSitz = .landesgerichtAlsASGAmSitz ∧
    arbeitsGericht618 .handelsgerichtWien = .arbeitsUndSozialgerichtWien ∧
    arbeitsGericht618 .nichtGeregelt = .nichtGeregelt ∧ arbeitsGericht618 .offen = .offen ∧
    arbeitsGericht618 (gericht617 zustaendigkeitMuster) = .landesgerichtAlsASGAmSitz ∧
    arbeitsGericht618 (gericht617 { zustaendigkeitMuster with sitz := .nochNichtBestimmt }) = .arbeitsUndSozialgerichtWien := by decide

theorem p618_verfahren_senat_beispiele :
    arbeitsVerfahrensrecht618 .aufhebungsklage = .asgg ∧ arbeitsVerfahrensrecht618 .feststellungsklage = .asgg ∧
    arbeitsVerfahrensrecht618 .angelegenheitDrittenTitels = .nichtGeregelt ∧ arbeitsVerfahrensrecht618 .sonstiges = .nichtGeregelt ∧
    oghSenat618 .ja = .nachGrundsaetzenParagraph10ffASGG ∧ oghSenat618 .nein = .nichtGeregelt ∧ oghSenat618 .offen = .offen := by decide

/-- OGH RS0129262: § 617 gilt für alle Schiedsverfahren mit Sitz in Österreich; liegt der Schiedsort nicht in Österreich, ist § 617 nicht anzuwenden. § 577 rechnet das Gegenstück: Bei Sitz in Österreich ist der Abschnitt anzuwenden, bei einem Sitz außerhalb Österreichs gehört § 617 nicht zu den Bestimmungen des Abs 2 (‚nicht geregelt‘; der Rechtssatz geht darüber hinaus und schließt die Anwendung aus). -/
theorem p617_nur_bei_inlaendischem_sitz :
    bestimmungAnzuwenden577 .inOesterreich 617 none .nein = .besteht ∧
    bestimmungAnzuwenden577 .nichtInOesterreich 617 none .nein = .nichtGeregelt ∧
    bestimmungAnzuwenden577 .nochNichtBestimmt 617 none .nein = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.Verbrauchersachen617
