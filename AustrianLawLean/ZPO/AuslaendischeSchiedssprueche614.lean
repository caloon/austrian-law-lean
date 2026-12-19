import AustrianLawLean.ZPO.Schiedsvereinbarung581
import AustrianLawLean.ZPO.Schiedsverfahren577

/-!
# Ausländische Schiedssprüche, Zuständigkeit und Verfahren im gerichtlichen Verfahren (§§ 614 bis 616 ZPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 614 (`NOR40072300`), § 615 (`NOR40152966`), § 616 (`NOR40152967`).

Zitate:
* **§ 614 ZPO:**
  * § 614 Abs 1 Satz 1: „Die Anerkennung und Vollstreckbarerklärung ausländischer Schiedssprüche richten sich nach den Bestimmungen der Exekutionsordnung, soweit nicht nach Völkerrecht oder in Rechtsakten der Europäischen Union anderes bestimmt ist.“
  * § 614 Abs 1 Satz 2: „Das Formerfordernis für die Schiedsvereinbarung gilt auch dann als erfüllt, wenn die Schiedsvereinbarung sowohl den Formvorschriften des § 583 als auch den Formvorschriften des auf die Schiedsvereinbarung anwendbaren Rechts entspricht.“
  * § 614 Abs 2: „Die Vorlage der Urschrift oder einer beglaubigten Abschrift der Schiedsvereinbarung nach Art IV Abs. 1 lit. b des New Yorker UN-Übereinkommens über die Anerkennung und Vollstreckung ausländischer Schiedssprüche ist nur nach Aufforderung durch das Gericht erforderlich.“
* **§ 615 ZPO:**
  * § 615: „Für die Klage auf Aufhebung eines Schiedsspruchs und die Klage auf Feststellung des Bestehens oder Nichtbestehens eines Schiedsspruchs sowie für Verfahren in Angelegenheiten nach dem dritten Titel ist der Oberste Gerichtshof zuständig.“
* **§ 616 ZPO:**
  * § 616 Abs 1: „Das Verfahren über die Klage auf Aufhebung eines Schiedsspruchs und die Klage auf Feststellung des Bestehens oder Nichtbestehens eines Schiedsspruchs richtet sich nach den Bestimmungen dieses Gesetzes über das Verfahren vor den Gerichtshöfen erster Instanz, das Verfahren in Angelegenheiten nach dem dritten Titel richtet sich nach den Bestimmungen des Außerstreitgesetzes über das Verfahren erster Instanz.“
  * § 616 Abs 2: „Auf Antrag einer Partei kann die Öffentlichkeit auch ausgeschlossen werden, wenn ein berechtigtes Interesse daran dargetan wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 614 (1 Treffer), § 615 (1 Treffer), § 616 (1 Treffer). Alle Treffer gelesen. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 614, OGH **RS0124090** (`ECLI:AT:OGH0002:2008:RS0124090`, 3Ob35/08f; 2008-09-03): »Die in § 614 Abs 2 ZPO erwähnte Vorlage soll nur dann gefordert werden, wenn Zweifel über das Vorliegen der Schiedsvereinbarung bestehen. Sie muss nicht einmal dann angeordnet werden, wenn dies vom Antragsgegner ausdrücklich beantragt wird, es liegt vielmehr im (pflichtgemäßen) Ermessen des Exekutionsgerichts, ob es eine solche Vorlage anordnet.« Einordnung: Konkretisiert § 614 Abs 2: Die Vorlage soll nur bei Zweifeln über das Vorliegen der Schiedsvereinbarung gefordert werden, auch ein ausdrücklicher Antrag des Antragsgegners verpflichtet nicht; Ermessen des Exekutionsgerichts. Modelliert als `aufforderungZurVorlage614` (Zweifel als notwendige Bedingung); siehe Spannungen.
* § 615, OGH **RS0131519** (`ECLI:AT:OGH0002:2017:RS0131519`, 4Ob92/17h; 10Ob11/24a; 2024-04-16): »§ 615 ZPO regelt die individuelle Zuständigkeit, nicht aber eine funktionelle Zuständigkeit. Eine Heilung nach § 104 Abs 3 JN ist daher möglich.« Einordnung: Zu § 615: individuelle, nicht funktionelle Zuständigkeit; Heilung nach § 104 Abs 3 JN möglich. Modelliert als `zustaendigkeitsart615` (je Verfahren), `heilungNachParagraph104Abs3JN615` und `heilungImVerfahren615`; siehe Spannungen.
* § 616, OGH **RS0132099** (`ECLI:AT:OGH0002:2017:RS0132099`, 18ONc2/17i; 2017-09-07): »Bemessungsgrundlage im Verfahren auf Bestellung eines Schiedsrichters ist der vom Antragsteller angegebene Streitwert des beabsichtigten Schiedsverfahrens.« Einordnung: Zu § 616: Bemessungsgrundlage im Verfahren auf Bestellung eines Schiedsrichters (Verfahren des dritten Titels) ist der vom Antragsteller angegebene Streitwert. Modelliert als `bemessungsgrundlageBestellung616`; Ergänzung ohne Widerspruch zum Text.

## Spannungen

### Aufforderung zur Vorlage der Schiedsvereinbarung nur bei Zweifeln
**Art:** Ergänzung

**Wortlaut:** § 614 Abs 2 ZPO: „Die Vorlage der Urschrift oder einer beglaubigten Abschrift der Schiedsvereinbarung nach Art IV Abs. 1 lit. b des New Yorker UN-Übereinkommens über die Anerkennung und Vollstreckung ausländischer Schiedssprüche ist nur nach Aufforderung durch das Gericht erforderlich.“ (`NOR40072300`)

**Rechtsprechung:** OGH RS0124090, eine Entscheidung von 2008: »Die in § 614 Abs 2 ZPO erwähnte Vorlage soll nur dann gefordert werden, wenn Zweifel über das Vorliegen der Schiedsvereinbarung bestehen. Sie muss nicht einmal dann angeordnet werden, wenn dies vom Antragsgegner ausdrücklich beantragt wird, es liegt vielmehr im (pflichtgemäßen) Ermessen des Exekutionsgerichts, ob es eine solche Vorlage anordnet.«

**Modell:** Der Wortlaut sagt nicht, wann das Gericht auffordert. `vorlageErforderlich614` rechnet den Wortlaut (ohne Aufforderung `ausgeschlossen`); `aufforderungZurVorlage614` rechnet den Rechtssatz (ohne Zweifel soll nicht aufgefordert werden: `ausgeschlossen`, bei Zweifel ‚nicht geregelt‘, weil das Ermessen bleibt). Satz `vorlage614_beispiele`.

### § 615 regelt die individuelle Zuständigkeit: Heilung nach § 104 Abs 3 JN
**Art:** Ergänzung

**Wortlaut:** § 615 ZPO: „Für die Klage auf Aufhebung eines Schiedsspruchs und die Klage auf Feststellung des Bestehens oder Nichtbestehens eines Schiedsspruchs sowie für Verfahren in Angelegenheiten nach dem dritten Titel ist der Oberste Gerichtshof zuständig.“ (`NOR40152966`)

**Rechtsprechung:** OGH RS0131519, Entscheidungen von 2017 bis 2024: »§ 615 ZPO regelt die individuelle Zuständigkeit, nicht aber eine funktionelle Zuständigkeit. Eine Heilung nach § 104 Abs 3 JN ist daher möglich.«

**Modell:** Der Wortlaut nennt keine Art der Zuständigkeit und keine Heilung. `oghZustaendig615` rechnet den Wortlaut; `heilungNachParagraph104Abs3JN615` rechnet den Rechtssatz (bei individueller Zuständigkeit `besteht`, bei funktioneller ‚nicht geregelt‘). Sätze `heilung615` und `zustaendigkeitsart615_beispiele`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Sowohl … als auch‘ (§ 614 Abs 1 Satz 2):** Das Formerfordernis gilt als erfüllt, wenn die Vereinbarung der Form nach § 583 und der Form des anwendbaren Rechts entspricht. Ob die Heilung durch Einlassung (§ 583 Abs 3, `Form583.geheilt`) das ‚Entsprechen‘ der Formvorschriften des § 583 bewirkt, sagt der Text nicht; `entsprichtFormvorschriften583` gibt dafür `offen`. Der Satz sagt ‚gilt auch dann‘: andere Fälle bleiben ‚nicht geregelt‘ (Satz `form614_beide_noetig`).
* **‚Soweit nicht anderes bestimmt‘ (§ 614 Abs 1 Satz 1):** Welches Völkerrecht oder Unionsrecht anderes bestimmt, sagt der Text nicht; `massgeblicheRegelung614` hat die Frage als Eingabe (Wertung).
* **§ 614 bei ausländischem Sitz:** § 577 Abs 2 zählt § 614 zu den Bestimmungen, die auch bei einem Sitz außerhalb Österreichs gelten (Satz `p614_auch_bei_auslaendischem_sitz`); die §§ 615 und 616 gehören nicht dazu.
* **§ 616 Abs 1:** Zwei Verfahrensrechte (ZPO für Aufhebungs- und Feststellungsklage, AußStrG für Verfahren des dritten Titels); ein anderes Verfahren ist ‚nicht geregelt‘.

## Befunde

Das Modul `AuslaendischeSchiedssprueche614` bildet §§ 614 bis 616 in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Ausländische Schiedssprüche (`regelung614_beispiele`, `form614_beispiele`, `form614_beide_noetig`, `vorlage614_beispiele`, `p614_auch_bei_auslaendischem_sitz`):** Maßgeblich ist die Exekutionsordnung, soweit Völkerrecht oder Unionsrecht nichts anderes bestimmen; Formerfordernis erfüllt bei Entsprechen der Form nach § 583 und des anwendbaren Rechts; Vorlage der Schiedsvereinbarung nur nach Aufforderung (und nach RS0124090 nur bei Zweifeln).
* **Zuständigkeit (`zustaendigkeit615_beispiele`, `heilung615`, `zustaendigkeitsart615_beispiele`, `heilung615_funktionell`):** Der Oberste Gerichtshof ist für Aufhebungsklage, Feststellungsklage und Verfahren des dritten Titels zuständig; die Zuständigkeit ist individuell und heilbar.
* **Verfahren (`verfahrensrecht616_beispiele`, `oeffentlichkeit616_beispiele`, `bemessungsgrundlage616_beispiele`):** Verfahrensrecht je Verfahrensart, Ausschluss der Öffentlichkeit auf Antrag bei berechtigtem Interesse, Bemessungsgrundlage im Bestellungsverfahren (RS0132099).

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss); ‚nur‘ ist notwendige Bedingung (`notwendigeBedingung`); Wertungen ohne Voreinstellung.
* § 614 Abs 1 Satz 2: ‚Entsprechen der Formvorschriften des § 583‘ ist als `Form583.gewahrt` gelesen; die Heilung nach § 583 Abs 3 ist `offen`.
* § 614 Abs 2: Die Vorlage ist ‚nur nach Aufforderung‘ erforderlich; ohne Aufforderung ist sie `ausgeschlossen`, mit Aufforderung bestimmt das Übereinkommen das Weitere (‚nicht geregelt‘).
* § 615 gilt für die drei genannten Verfahren; bei Verbraucherbeteiligung geht § 617 Abs 8 vor (Modul `Verbrauchersachen617`).
* § 616 Abs 2: ‚auch ausgeschlossen werden‘ ist eine Befugnis bei Antrag und dargetanem berechtigtem Interesse (hinreichend).
* Rechtssätze zu den §§ 614 bis 616: alle drei gelesen; keiner nennt eine frühere Gliederung.

## Mutationstest

Lauf am 19. Dezember 2026 (`-j 2`, Verzeichnis `~/scratch/mut/z17/`): 20 Mutanten, 17 gültig, 15 getötet, 2 überlebt, 3 ungültig (Fehler in einer Definition).

* **Überlebende (2):** `formerfordernisErfuellt614` und `oeffentlichkeitAusschliessbar616`: vertauschte Operanden der kommutativen `Wertung.und` (in Lean bewiesen, Hilfsdatei außerhalb des Repos); gleichwertig.
* **Sätze ohne brechenden Mutanten (4/11):** `p614_auch_bei_auslaendischem_sitz` (prüft `bestimmungAnzuwenden577` aus einem anderen Modul; ein Mutant in diesem Modul kann ihn nicht brechen), `zustaendigkeit615_beispiele`, `heilung615_funktionell`, `bemessungsgrundlage616_beispiele` (ihre Definitionen haben keinen gültigen Werkzeug-Mutanten; Handmutanten brechen sie).
* **Definitionen ohne Killer:** keine.
* **Definitionen ohne gültigen Werkzeug-Mutanten:** `aufforderungZurVorlage614`, `oghZustaendig615`, `heilungNachParagraph104Abs3JN615`, `bemessungsgrundlageBestellung616`; abgedeckt durch sieben Handmutanten (eigenes Skript außerhalb des Repos, kein Protokoll im Repository): Ergebnisse vertauscht, `notwendigeBedingung` gegen `folgeWenn`, Fristen um einen Tag verschoben, `Wertung.nicht` entfernt; alle gültig und von mindestens einem Satz getötet.

* **Nachlauf nach der Review-Änderung (19. Dezember 2026, `--def zustaendigkeitsart615`, `--def heilungImVerfahren615`, `--def bemessungsgrundlageBestellung616`, `-j 2`):** 9 Mutanten, 4 gültig, 4 getötet, 0 überlebt, 5 ungültig. `heilungImVerfahren615` hat keinen gültigen Werkzeug-Mutanten; drei Handmutanten (Fall ohne Zuständigkeit auf `besteht`, Ergebnis des Rechtssatzes auf ‚nicht geregelt‘, Zuständigkeitsart fest auf funktionell) sind alle gültig und vom Satz `heilung615` getötet.

## Nicht modelliert

Nicht abgebildet sind die Voraussetzungen und Wirkungen der Anerkennung und Vollstreckbarerklärung nach der Exekutionsordnung und dem New Yorker Übereinkommen, die Heilung nach § 104 Abs 3 JN im Einzelnen und das Verfahren nach dem Außerstreitgesetz. Alle Stellen der §§ 614 bis 616 sind modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 614 bis 616 ZPO, OGH RS0124090, RS0131519, RS0132099 | `regelung614_beispiele`, `form614_beispiele`, `form614_beide_noetig`, `vorlage614_beispiele`, `p614_auch_bei_auslaendischem_sitz`, `zustaendigkeit615_beispiele`, `heilung615`, `zustaendigkeitsart615_beispiele`, `heilung615_funktionell`, `verfahrensrecht616_beispiele`, `oeffentlichkeit616_beispiele`, `bemessungsgrundlage616_beispiele`

namespace AustrianLawLean.ZPO.AuslaendischeSchiedssprueche614

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.Schiedsvereinbarung581 (Form583)
open AustrianLawLean.ZPO.Schiedsverfahren577 (Sitz577 bestimmungAnzuwenden577)

/-! ## Ausländische Schiedssprüche (§ 614) -/

/-- Die für Anerkennung und Vollstreckbarerklärung ausländischer Schiedssprüche maßgebliche Regelung (Abs 1 Satz 1). -/
inductive Regelung614 where
  /-- Die Bestimmungen der Exekutionsordnung. -/
  | exekutionsordnung
  /-- Das Völkerrecht oder Rechtsakte der Europäischen Union bestimmen anderes. -/
  | voelkerrechtOderUnionsrecht
  /-- Ob Völkerrecht oder Unionsrecht anderes bestimmt, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 614 Abs 1 Satz 1:** Die Anerkennung und Vollstreckbarerklärung ausländischer Schiedssprüche richten sich nach den Bestimmungen der Exekutionsordnung, soweit nicht nach Völkerrecht oder in Rechtsakten der Europäischen Union anderes bestimmt ist: `exekutionsordnung`, wenn nichts anderes bestimmt ist, sonst das Völkerrecht oder Unionsrecht; `offen`, wenn offen ist, ob anderes bestimmt ist.
    * @key p614/abs1/satz1 -/
def massgeblicheRegelung614 (voelkerrechtOderUnionsrechtBestimmtAnderes : Wertung) : Regelung614 :=
  match voelkerrechtOderUnionsrechtBestimmtAnderes with
  | .ja => .voelkerrechtOderUnionsrecht
  | .nein => .exekutionsordnung
  | .offen => .offen

/-- Ob die Schiedsvereinbarung den Formvorschriften des § 583 entspricht, als Wertung aus der Form nach § 583: `gewahrt` ist `ja`, `mangelhaft` `nein`; bei `geheilt` (Heilung durch Einlassung nach § 583 Abs 3) und `offen` ist ‚entspricht den Formvorschriften‘ nicht entschieden (`offen`: Wortlautfrage, ob die Heilung genügt). -/
def entsprichtFormvorschriften583 : Form583 → Wertung
  | .gewahrt => .ja
  | .mangelhaft => .nein
  | .geheilt => .offen
  | .offen => .offen

/-- **§ 614 Abs 1 Satz 2:** Das Formerfordernis für die Schiedsvereinbarung gilt auch dann als erfüllt, wenn die Schiedsvereinbarung sowohl den Formvorschriften des § 583 als auch den Formvorschriften des auf die Schiedsvereinbarung anwendbaren Rechts entspricht: `besteht` (gilt als erfüllt), wenn beides zutrifft; sonst regelt der Satz nichts (‚nicht geregelt‘: ‚auch dann‘ ist keine Beschränkung); `offen`, wenn eines davon offen ist und das andere zutrifft. Die Form nach § 583 wird nach `Form583` gerechnet.
    * @key p614/abs1/satz2 -/
def formerfordernisErfuellt614 (form583 : Form583) (entsprichtFormvorschriftenDesAnwendbarenRechts : Wertung) : Ausgang :=
  folgeWenn (Wertung.und (entsprichtFormvorschriften583 form583) entsprichtFormvorschriftenDesAnwendbarenRechts)

/-- **§ 614 Abs 2:** Die Vorlage der Urschrift oder einer beglaubigten Abschrift der Schiedsvereinbarung nach Art IV Abs 1 lit b des New Yorker UN-Übereinkommens ist nur nach Aufforderung durch das Gericht erforderlich: ohne Aufforderung `ausgeschlossen` (notwendige Bedingung), mit Aufforderung regelt Abs 2 nichts weiter (‚nicht geregelt‘; ob die Vorlage dann erforderlich ist, bestimmt das Übereinkommen).
    * @key p614/abs2 -/
def vorlageErforderlich614 (aufforderungDurchDasGericht : Bool) : Ausgang :=
  notwendigeBedingung (Wertung.ofBool aufforderungDurchDasGericht)

/-- **Rechtsprechung zu § 614 Abs 2 (OGH RS0124090):** Die Vorlage soll nur dann gefordert werden, wenn Zweifel über das Vorliegen der Schiedsvereinbarung bestehen: Zweifel sind notwendige Bedingung (ohne Zweifel `ausgeschlossen`, bei Zweifel ‚nicht geregelt‘, weil die Anordnung im pflichtgemäßen Ermessen des Exekutionsgerichts liegt; `offen`, wenn die Zweifel offen sind); ein ausdrücklicher Antrag des Antragsgegners ändert nichts und hat daher keinen Parameter.
    * Keine Stelle des Gesetzes; Rechtssatz zu § 614 Abs 2. -/
def aufforderungZurVorlage614 (zweifelAmVorliegenDerSchiedsvereinbarung : Wertung) : Ausgang :=
  notwendigeBedingung zweifelAmVorliegenDerSchiedsvereinbarung

/-! ## Zuständigkeit (§ 615) -/

/-- Die Art des Verfahrens, für das § 615 und § 616 die Zuständigkeit und das Verfahren regeln. -/
inductive Verfahren615 where
  /-- Die Klage auf Aufhebung eines Schiedsspruchs. -/
  | aufhebungsklage
  /-- Die Klage auf Feststellung des Bestehens oder Nichtbestehens eines Schiedsspruchs. -/
  | feststellungsklage
  /-- Ein Verfahren in Angelegenheiten nach dem dritten Titel (§§ 586 ff). -/
  | angelegenheitDrittenTitels
  /-- Jedes andere Verfahren. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- **§ 615:** Für die Klage auf Aufhebung eines Schiedsspruchs, die Klage auf Feststellung des Bestehens oder Nichtbestehens eines Schiedsspruchs und für Verfahren in Angelegenheiten nach dem dritten Titel ist der Oberste Gerichtshof zuständig: `besteht` für diese drei Verfahren, für andere ‚nicht geregelt‘. Bei Schiedsverfahren mit Verbraucherbeteiligung geht § 617 Abs 8 vor (Modul `Verbrauchersachen617`).
    * @key p615/t1 -/
def oghZustaendig615 : Verfahren615 → Ausgang
  | .sonstiges => .nichtGeregelt
  | _ => .besteht

/-- Die Art der in § 615 geregelten Zuständigkeit. -/
inductive Zustaendigkeitsart615 where
  /-- Individuelle Zuständigkeit (Zuweisung an ein bestimmtes Gericht). -/
  | individuell
  /-- Funktionelle Zuständigkeit (Zuweisung nach der Aufgabe im Instanzenzug). -/
  | funktionell
  deriving DecidableEq, Repr

/-- **Rechtsprechung zu § 615 (OGH RS0131519):** § 615 regelt die individuelle Zuständigkeit, nicht aber eine funktionelle Zuständigkeit: Für die drei Verfahren des § 615 (Aufhebungsklage, Feststellungsklage, Angelegenheiten des dritten Titels) ist die Zuständigkeit individuell (`some .individuell`); für jedes andere Verfahren regelt § 615 und damit der Rechtssatz nichts (`none`).
    * Keine Stelle des Gesetzes; Rechtssatz zu § 615. -/
def zustaendigkeitsart615 : Verfahren615 → Option Zustaendigkeitsart615
  | .sonstiges => none
  | _ => some .individuell

/-- **Rechtsprechung zu § 615 (OGH RS0131519):** Eine Heilung nach § 104 Abs 3 JN ist möglich, weil § 615 die individuelle Zuständigkeit regelt: `besteht` bei individueller Zuständigkeit; bei funktioneller regelt der Rechtssatz nichts (‚nicht geregelt‘).
    * Keine Stelle des Gesetzes; Rechtssatz zu § 615. -/
def heilungNachParagraph104Abs3JN615 : Zustaendigkeitsart615 → Ausgang
  | .individuell => .besteht
  | .funktionell => .nichtGeregelt

/-- **Rechtsprechung zu § 615 (OGH RS0131519):** Ob im Verfahren `v` eine Heilung nach § 104 Abs 3 JN möglich ist: `besteht` für die Verfahren des § 615 (individuelle Zuständigkeit), für andere Verfahren ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtssatz zu § 615. -/
def heilungImVerfahren615 (v : Verfahren615) : Ausgang :=
  match zustaendigkeitsart615 v with
  | none => .nichtGeregelt
  | some a => heilungNachParagraph104Abs3JN615 a

/-! ## Verfahren (§ 616) -/

/-- Das für ein Verfahren nach § 616 Abs 1 maßgebende Verfahrensrecht. -/
inductive Verfahrensrecht616 where
  /-- Die Bestimmungen der Zivilprozessordnung über das Verfahren vor den Gerichtshöfen erster Instanz. -/
  | zpoGerichtshoefeErsterInstanz
  /-- Die Bestimmungen des Außerstreitgesetzes über das Verfahren erster Instanz. -/
  | aussStrGErsterInstanz
  /-- § 616 Abs 1 regelt das Verfahrensrecht nicht (‚nicht geregelt‘). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 616 Abs 1:** Das Verfahren über die Aufhebungsklage und die Feststellungsklage richtet sich nach den Bestimmungen der ZPO über das Verfahren vor den Gerichtshöfen erster Instanz, das Verfahren in Angelegenheiten nach dem dritten Titel nach den Bestimmungen des Außerstreitgesetzes über das Verfahren erster Instanz.
    * @key p616/abs1 -/
def verfahrensrecht616 : Verfahren615 → Verfahrensrecht616
  | .aufhebungsklage => .zpoGerichtshoefeErsterInstanz
  | .feststellungsklage => .zpoGerichtshoefeErsterInstanz
  | .angelegenheitDrittenTitels => .aussStrGErsterInstanz
  | .sonstiges => .nichtGeregelt

/-- **§ 616 Abs 2:** Auf Antrag einer Partei kann die Öffentlichkeit auch ausgeschlossen werden, wenn ein berechtigtes Interesse daran dargetan wird: `besteht` die Befugnis bei Antrag einer Partei und dargetanem berechtigtem Interesse; sonst regelt der Satz nichts (‚nicht geregelt‘); `offen`, wenn das Interesse offen ist.
    * @key p616/abs2 -/
def oeffentlichkeitAusschliessbar616 (antragEinerPartei : Bool) (berechtigtesInteresseDargetan : Wertung) : Ausgang :=
  folgeWenn (Wertung.und (Wertung.ofBool antragEinerPartei) berechtigtesInteresseDargetan)

/-- **Rechtsprechung zu § 616 (OGH RS0132099):** Bemessungsgrundlage im Verfahren auf Bestellung eines Schiedsrichters ist der vom Antragsteller angegebene Streitwert des beabsichtigten Schiedsverfahrens: der angegebene Streitwert, wenn es ein Verfahren auf Bestellung eines Schiedsrichters ist und der Antragsteller einen angegeben hat; für andere Verfahren und ohne Angabe regelt der Rechtssatz nichts (`none`).
    * Keine Stelle des Gesetzes; Rechtssatz zu § 616. -/
def bemessungsgrundlageBestellung616 (verfahrenAufBestellungEinesSchiedsrichters : Bool) (angegebenerStreitwert : Option Nat) : Option Nat :=
  if verfahrenAufBestellungEinesSchiedsrichters then angegebenerStreitwert else none

/-! ## Beispiele und Sätze -/

theorem regelung614_beispiele :
    massgeblicheRegelung614 .nein = .exekutionsordnung ∧
    massgeblicheRegelung614 .ja = .voelkerrechtOderUnionsrecht ∧
    massgeblicheRegelung614 .offen = .offen := by decide

theorem form614_beispiele :
    formerfordernisErfuellt614 .gewahrt .ja = .besteht ∧
    formerfordernisErfuellt614 .gewahrt .nein = .nichtGeregelt ∧
    formerfordernisErfuellt614 .mangelhaft .ja = .nichtGeregelt ∧
    formerfordernisErfuellt614 .gewahrt .offen = .offen ∧
    formerfordernisErfuellt614 .geheilt .ja = .offen ∧
    formerfordernisErfuellt614 .geheilt .nein = .nichtGeregelt ∧
    formerfordernisErfuellt614 .offen .ja = .offen ∧
    formerfordernisErfuellt614 .mangelhaft .offen = .nichtGeregelt := by decide

/-- Die Form nach § 583 allein genügt nicht: Entspricht die Vereinbarung dem anwendbaren Recht nicht, gilt das Formerfordernis nach Satz 2 nicht als erfüllt (der Satz regelt dann nichts). -/
theorem form614_beide_noetig (f : Form583) :
    formerfordernisErfuellt614 f .nein ≠ .besteht := by
  cases f <;> decide

theorem vorlage614_beispiele :
    vorlageErforderlich614 false = .ausgeschlossen ∧ vorlageErforderlich614 true = .nichtGeregelt ∧
    aufforderungZurVorlage614 .nein = .ausgeschlossen ∧ aufforderungZurVorlage614 .ja = .nichtGeregelt ∧
    aufforderungZurVorlage614 .offen = .offen := by decide

/-- § 614 gehört zu den Bestimmungen, die auch bei einem Sitz des Schiedsgerichts außerhalb Österreichs oder noch unbestimmtem Sitz anzuwenden sind (§ 577 Abs 2); die §§ 615 und 616 nicht. -/
theorem p614_auch_bei_auslaendischem_sitz :
    bestimmungAnzuwenden577 .nichtInOesterreich 614 none .nein = .besteht ∧
    bestimmungAnzuwenden577 .nochNichtBestimmt 614 none .nein = .besteht ∧
    bestimmungAnzuwenden577 .nichtInOesterreich 615 none .nein = .nichtGeregelt ∧
    bestimmungAnzuwenden577 .nichtInOesterreich 616 none .nein = .nichtGeregelt := by decide

theorem zustaendigkeit615_beispiele :
    oghZustaendig615 .aufhebungsklage = .besteht ∧ oghZustaendig615 .feststellungsklage = .besteht ∧
    oghZustaendig615 .angelegenheitDrittenTitels = .besteht ∧ oghZustaendig615 .sonstiges = .nichtGeregelt := by decide

/-- RS0131519: Die Zuständigkeit des § 615 ist individuell; die Heilung nach § 104 Abs 3 JN ist möglich. -/
theorem heilung615 :
    heilungImVerfahren615 .aufhebungsklage = .besteht ∧ heilungImVerfahren615 .feststellungsklage = .besteht ∧
    heilungImVerfahren615 .angelegenheitDrittenTitels = .besteht ∧ heilungImVerfahren615 .sonstiges = .nichtGeregelt := by decide

/-- Die drei Verfahren des § 615 haben eine individuelle Zuständigkeit, andere keine Angabe. -/
theorem zustaendigkeitsart615_beispiele :
    zustaendigkeitsart615 .aufhebungsklage = some .individuell ∧ zustaendigkeitsart615 .feststellungsklage = some .individuell ∧
    zustaendigkeitsart615 .angelegenheitDrittenTitels = some .individuell ∧ zustaendigkeitsart615 .sonstiges = none := by decide

theorem heilung615_funktionell : heilungNachParagraph104Abs3JN615 .funktionell = .nichtGeregelt := by decide

theorem verfahrensrecht616_beispiele :
    verfahrensrecht616 .aufhebungsklage = .zpoGerichtshoefeErsterInstanz ∧
    verfahrensrecht616 .feststellungsklage = .zpoGerichtshoefeErsterInstanz ∧
    verfahrensrecht616 .angelegenheitDrittenTitels = .aussStrGErsterInstanz ∧
    verfahrensrecht616 .sonstiges = .nichtGeregelt := by decide

theorem oeffentlichkeit616_beispiele :
    oeffentlichkeitAusschliessbar616 true .ja = .besteht ∧
    oeffentlichkeitAusschliessbar616 true .nein = .nichtGeregelt ∧
    oeffentlichkeitAusschliessbar616 false .ja = .nichtGeregelt ∧
    oeffentlichkeitAusschliessbar616 true .offen = .offen ∧
    oeffentlichkeitAusschliessbar616 false .offen = .nichtGeregelt := by decide

theorem bemessungsgrundlage616_beispiele :
    bemessungsgrundlageBestellung616 true (some 50000) = some 50000 ∧
    bemessungsgrundlageBestellung616 true none = none ∧
    bemessungsgrundlageBestellung616 false (some 50000) = none := by decide

end AustrianLawLean.ZPO.AuslaendischeSchiedssprueche614
