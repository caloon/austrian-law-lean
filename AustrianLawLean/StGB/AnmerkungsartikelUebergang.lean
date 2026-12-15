import AustrianLawLean.StGB.UebergangStammfassung

/-!
# Anmerkungsartikel des StGB: Inkrafttreten und Übergang der Novellen

Fassung: RIS, geltende Fassung vom 13. Dezember 2026 (Gesamtfassung, abgerufen am 15. Dezember 2026), CC BY 4.0. Strafgesetzbuch (StGB, Gesetzesnummer `10002296`). Das RIS führt unter dem StGB Anmerkungsartikel, die in Novellen stehen (Inkrafttreten, Übergang, Vollziehung). Die Artikelnummer kommt in der Gesamtfassung mehrfach vor. **Dokumentnummer und Text wurden gegeneinander geprüft:** die Anmerkung am Kopf des Dokuments („Anm.: aus BGBl. …“) bestimmt die Novelle. Nur Art. 1 (BGBl. I Nr. 136/2004), Art. 9 (BGBl. Nr. 599/1988) und Art. 10 (BGBl. I Nr. 134/2002) haben in der Gesamtfassung eine eindeutige Nummer; nur diese drei tragen Schlüssel. Alle übrigen stehen in `stand.json` mit BGBl.-Zusatz in der Nummer, aber ohne Schlüssel, weil `tools/stellen.py` mehrdeutige Artikelnummern nicht auflösen kann.

Dieses Modul behandelt 18 Dokumente (die elf Umsetzungs- und Notifikationshinweise stehen in `StGB.AnmerkungsartikelUmsetzung`):

| Dokument | Artikel | Kundmachung | Inhalt |
|---|---|---|---|
| `NOR40059242` | Art. 1 | BGBl. I Nr. 136/2004 | Änderung (lit. A), Inkrafttreten 1. Jänner 2005 (lit. B), Übergang (lit. C) |
| `NOR12160279` | Art. 2 | BGBl. Nr. 527/1993 | Inkrafttreten 1. Oktober 1993, Verweisungen |
| `NOR40254292` | Art. 2 | BGBl. I Nr. 100/2023 | Inkrafttreten 1. September 2023, Evaluierung bis 31. Dezember 2027, Bericht bis 30. Juni 2028 |
| `NOR40009840` | Art. 3 | BGBl. I Nr. 58/2000 | Inkrafttreten 1. August 2000, Übergang |
| `NOR40166583` | Art. 3 | BGBl. I Nr. 106/2014 | Inkrafttreten 1. Jänner 2015, Nichtverjährung für Altfälle im 25. Abschnitt |
| `NOR40017156` | Art. 4 | BGBl. I Nr. 19/2001 | Inkrafttreten, Übergang, Zuständigkeit junge Erwachsene |
| `NOR40110135` | Art. 4 | BGBl. I Nr. 98/2009 | Inkrafttreten 1. September 2009 (Z 4: 1. Jänner 2010), Übergang |
| `NOR12160370` | Art. 5 | BGBl. I Nr. 153/1998 | Inkrafttreten 1. Oktober 1998, Übergang, § 58 Abs. 3 Z 3 |
| `NOR40235990` | Art. 5 | BGBl. I Nr. 159/2021 | Inkrafttreten 1. September 2021 und 1. Jänner 2022, §§ 52b, 53 Abs. 5 |
| `NOR40059918` | Art. 6 | BGBl. I Nr. 152/2004 | Übergang |
| `NOR40077314` | Art. 6 | BGBl. I Nr. 56/2006 | Übergang |
| `NOR40093019` | Art. 6 | BGBl. I Nr. 93/2007 | Übergang |
| `NOR40250139` | Art. 6 | BGBl. I Nr. 223/2022 | Inkrafttreten 1. März 2023, Entlassung ohne Probezeit |
| `NOR40023151` | Art. 7 | BGBl. I Nr. 105/1997 | Inkrafttreten (mehrere Termine), Maßnahmen, Bericht, Vollziehung |
| `NOR40050412` | Art. 7 | BGBl. I Nr. 152/2004 | Übergang |
| `NOR40093665` | Art. 7 | BGBl. I Nr. 109/2007 | Übergang |
| `NOR12160230` | Art. 9 | BGBl. Nr. 599/1988 | Übergang, Straffestsetzung, Tilgung, Strafregister, Verordnungen |
| `NOR40033833` | Art. 10 | BGBl. I Nr. 134/2002 | Übergang |

Zitate (aus den NOR-Dokumenten):
* **Art. 1 (BGBl. I Nr. 136/2004, `NOR40059242`):** „Dieser Artikel tritt mit 1. Jänner 2005 in Kraft.“ „Die durch lit. A dieses Artikels geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem In-Kraft-Treten das Urteil in erster Instanz gefällt worden ist.“ „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“
* **Art. 9 (BGBl. Nr. 599/1988, `NOR12160230`):** Abs. 1: „Nach Aufhebung eines Urteils oder Erkenntnisses infolge Nichtigkeitsbeschwerde, Berufung oder Wiederaufnahme des Strafverfahrens ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“ Abs. 5: „Die durch Art. III geänderten Bestimmungen des Tilgungsgesetzes 1972 sind auf Verurteilungen nicht anzuwenden, die vor dem 1. Jänner 1990 rechtskräftig werden.“
* **Art. 10 (BGBl. I Nr. 134/2002, `NOR40033833`):** „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“
* **Art. 3 (BGBl. I Nr. 106/2014, `NOR40166583`) Abs. 2:** „Vor dem Inkrafttreten des Bundesgesetzes BGBl. I Nr. 106/2014 begangene Taten, deren Strafbarkeit zu diesem Zeitpunkt noch nicht erloschen ist und bei denen die Verjährung nicht schon aus einem anderen Grund ausgeschlossen ist, verjähren nicht, soweit sie den Tatbestand einer nach dem fünfundzwanzigsten Abschnitt des Strafgesetzbuches in der Fassung des Bundesgesetzes BGBl. I Nr. 106/2014 strafbaren Handlung erfüllen würden.“
* **Art. 5 (BGBl. I Nr. 159/2021, `NOR40235990`) Abs. 2:** „Die §§ 52b und 53 Abs. 5 des Strafgesetzbuches in der Fassung dieses Bundesgesetzes sind auch auf vor dem 1. Jänner 2022 begangene Taten anzuwenden, sofern die bedingte Entlassung nach dem 31. Dezember 2021 ausgesprochen wird.“
* **Art. 6 (BGBl. I Nr. 223/2022, `NOR40250139`) Abs. 2 Satz 1:** „Zum Zeitpunkt des Inkrafttretens dieses Bundesgesetzes Untergebrachte, bei denen die erstmalige Überprüfung der Notwendigkeit der weiteren Unterbringung nach Inkrafttreten ergibt, dass sie nach den Bestimmungen dieses Bundesgesetzes überhaupt nicht untergebracht werden dürften, sind unverzüglich ohne Bestimmung einer Probezeit zu entlassen.“
* **Art. 5 (BGBl. I Nr. 153/1998, `NOR12160370`) Abs. 3:** „§ 58 Abs. 3 Z 3 StGB in der Fassung dieses Bundesgesetzes ist auch auf vor dem Inkrafttreten begangene Taten anzuwenden, sofern die Strafbarkeit zu diesem Zeitpunkt nicht bereits erloschen ist.“
* **Art. 4 (BGBl. I Nr. 19/2001, `NOR40017156`) Abs. 3 Satz 1:** „Für Strafsachen junger Erwachsener (§ 46a Abs. 1 JGG in der Fassung des Art. I Z 9 dieses Bundesgesetzes), die vor dem 1. Juli 2001 anhängig geworden sind, bleibt das bisher zuständige Gericht auch nach dem 30. Juni 2001 weiterhin zuständig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, abgefragt am 15. Dezember 2026 (`tools/paket_vorbereiten.py`, Abfrage „StGB Art<Nummer>“): 0 Treffer. Die Abfrage kann die Artikel verschiedener Novellen nicht unterscheiden und erfasst Rechtssätze nicht, die das RIS unter dem Änderungsgesetz verschlagwortet; sie ist deshalb kein Beleg dafür, dass es keine Rechtsprechung zu diesen Artikeln gibt. Es wurde kein Rechtssatz zu diesen Artikeln gelesen. Die gleich lautende Regel des § 326 Abs. 2 StGB (Stammfassung) ist in `StGB.UebergangStammfassung` mit Rechtssätzen belegt (RS0096515, RS0096519); dass diese auch für die gleich lautenden Übergangsartikel gelten, ist eine Annahme (Analogie), keine gelesene Aussage. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt, weil keine Rechtsprechung zu den Artikeln gelesen wurde.

**Wortlautfragen** (nicht als Spannung geführt):
* Art. 7 (BGBl. I Nr. 105/1997) Abs. 3 spricht vom „Außerkrafttreten nach Abs. 1“; Abs. 1 nennt nur Inkrafttretenstermine. Das Außerkrafttreten ist im vorliegenden Dokument nicht bestimmbar; das Modell führt die Frist nicht.
* Art. 7 (BGBl. I Nr. 105/1997) Abs. 1a nennt „Art. I (Anm.: richtig: Art. VII)“; das Modell folgt der Anmerkung des RIS nicht und führt den Termin des Abs. 1a nur als solchen (1. Jänner 2002).
* Die Seite des Dokuments `NOR40050412` nennt als Kundmachungsorgan „BGBl. I Nr. 15/2004“, die Anmerkung im Text „BGBl. I Nr. 152/2004“. Das Modell folgt der Anmerkung im Text (Befund; die Dokumentnummer ist maßgeblich).
* Art. 1 (BGBl. I Nr. 136/2004) lit. C spricht von „lit. A dieses Artikels“; die Übergangsregel gilt für die dort geänderten Strafbestimmungen, die das Modell nicht einzeln führt.

## Befunde

* **Gleich lautende Übergangsregel (`uebergangsregel`, `art1_urteil`, `art9_urteil`, `art10_urteil`):** Elf Novellen (136/2004, 58/2000, 19/2001, 98/2009, 153/1998, 152/2004 zweimal, 56/2006, 93/2007, 109/2007, 134/2002) sagen mit denselben Worten wie § 326 Abs. 2 StGB (Stammfassung): Strafbestimmungen sind nicht anzuwenden, wenn das Urteil erster Instanz vor dem Inkrafttreten gefällt wurde; nach Aufhebung aus fünf genannten Gründen gilt „§§ 1, 61“. Art. IX (BGBl. Nr. 599/1988) nennt nur drei Gründe und spricht von „Urteil oder Erkenntnis“. Das Modell verwendet dieselbe Funktion `uebergangUrteil` wie bei § 326; das Inkrafttreten ist nur dort im Dokument bestimmt, wo der Artikel es nennt (Art. 1, 58/2000, 98/2009, 153/1998, 19/2001), sonst ist es Parameter.
* **Art. 4 (BGBl. I Nr. 19/2001) Abs. 1:** zwei Inkrafttretenstermine (Folgetag der Kundmachung für einen Teil, 1. Juli 2001 für den Rest); `inkraft19_2001` nimmt den Kundmachungstag als Parameter.
* **Art. 4 (BGBl. I Nr. 98/2009) Abs. 1:** 1. September 2009, davon ausgenommen § 117 Abs. 5 StGB (1. Jänner 2010); `inkraft98_2009`.
* **Nichtverjährung (BGBl. I Nr. 106/2014, `nichtVerjaehrt`):** Die Regel hat vier Voraussetzungen (vor 1. Jänner 2015 begangen, Strafbarkeit nicht erloschen, Verjährung nicht aus anderem Grund ausgeschlossen, Tatbestand eines Delikts des 25. Abschnitts); fehlt eine Eingabe, bleibt das Ergebnis offen. Trifft eine Voraussetzung nicht zu, sagt die Regel nichts (`offen`), das heißt nicht „verjährt“.
* **Tilgungsgesetz (BGBl. Nr. 599/1988 Abs. 5, `tilgungsgesetzNichtAnzuwenden`):** Rechtskraft vor dem 1. Jänner 1990: nicht anzuwenden; am 1. Jänner 1990 oder später sagt Abs. 5 nichts.
* **Strafregister (Abs. 6, `bezeichnung`):** bis 31. Dezember 1989 alte, ab 1. Jänner 1990 neue Bezeichnung.

**Annahmen:** (1) „Vor dem Inkrafttreten“ heißt vor dem Beginn des Inkrafttretenstages (wie bei § 326). (2) Die Gründe „Berufung“ und „Erneuerung“ werden, wie bei § 326, als Berufung wegen der Schuld und als Erneuerung des Strafverfahrens gelesen; eine Berufung nur gegen die Strafe hebt das Urteil nicht auf. (3) Die Zeitpunkte, die der Artikel nicht nennt, sind Parameter. (4) Datumsangaben des Textes gelten ohne Rücksicht auf spätere Änderungen.

## Nicht modelliert

* @nicht-modelliert art9/abs2: Verweis auf §§ 15 und 16 des Gesetzes, dessen Wortlaut nicht Gegenstand dieses Pakets ist.
* @nicht-modelliert art9/abs3: Verfahrensrecht der Rechtsmittel gegen vormundschafts-, pflegschafts- und jugendwohlfahrtsrechtliche Verfügungen; die „bisherigen Bestimmungen“ sind nicht Teil des Modells.
* @nicht-modelliert art9/abs4/satz1: Zuständigkeit und Zusammensetzung der Gerichte in anhängigen Verfahren (Gerichtsorganisation), nicht Teil des Strafrechts-Modells.
* @nicht-modelliert art9/abs4/satz2: Gerichtsorganisation (zuständiges Gericht für noch nicht eingebrachte Anklageschriften).
* @nicht-modelliert art9/abs4/satz3: Gerichtsorganisation (Zuständigkeit nach Aufhebung eines Urteils).
* @nicht-modelliert art9/abs8/satz2: Verweis auf andere Bundesgesetze; die Umstellung der Verweisungen auf neue Bestimmungen betrifft deren Wortlaut, nicht das StGB-Modell.
* @nicht-modelliert art9/abs8/satz1: Auslegungsregel für dynamische Verweisungen, die in keinem Modul geprüft werden kann.
* Alle übrigen Absätze der nicht eindeutig nummerierten Artikel sind weder im Kopf noch im Code mit Schlüsseln geführt (`tools/stellen.py` kann sie nicht auflösen); sie sind in der Tabelle oben und in den Befunden beschrieben. Nicht modelliert innerhalb dieser Artikel: Art. 7 (BGBl. I Nr. 105/1997) Abs. 2 bis 4 (organisatorische Maßnahmen, Bericht, Vollziehung), Art. 4 (BGBl. I Nr. 19/2001) Abs. 3 Satz 2 und 3 sowie Abs. 4, Art. 6 (BGBl. I Nr. 223/2022) Abs. 2 Satz 2 (Anwendung der §§ 157a ff StVG), Art. 2 (BGBl. Nr. 527/1993) Abs. 2 und Art. IX Abs. 8 Satz 2 (Verweisungen auf neue Bestimmungen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGB.AnmerkungsartikelUebergang

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen
open AustrianLawLean.StGB.UebergangStammfassung

/-- Die fünf Aufhebungsgründe der gleich lautenden Übergangsregel: Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme, Erneuerung des Strafverfahrens, Einspruch. -/
def gruendeFuenf : List Rechtsmittelerfolg :=
  [.nichtigkeitsbeschwerde, .berufungWegenSchuld, .wiederaufnahme, .erneuerung, .einspruch]

/-- Die drei Aufhebungsgründe in Art. IX (BGBl. Nr. 599/1988) Abs. 1: Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme. -/
def gruendeDrei : List Rechtsmittelerfolg :=
  [.nichtigkeitsbeschwerde, .berufungWegenSchuld, .wiederaufnahme]

/-- Die gleich lautende Übergangsregel der Novellen mit fünf Gründen; `inkraft` ist der Tag des Inkrafttretens der geänderten Bestimmungen. -/
def uebergangsregel (inkraft : Datum) (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) :
    Option Vorgehen :=
  uebergangUrteil gruendeFuenf inkraft urteil erfolg

/-- Art. 1 lit. B: Der Artikel tritt mit 1. Jänner 2005 in Kraft. Die lit. A desselben Satzes ist die Änderungsanweisung (die Änderungen stehen bei den geänderten Paragraphen) und nicht Inhalt des Modells.
    @key art1/t1/satz1 -/
def inkraft136_2004 : Datum := ⟨2005, 1, 1⟩

/-- Art. 1 lit. C Satz 1 und 2 (BGBl. I Nr. 136/2004): Urteil erster Instanz vor dem 1. Jänner 2005; Satz 2 nach Aufhebung aus einem der fünf Gründe.
    @key art1/t1/satz2, art1/t1/satz3 -/
def art1_urteil (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) : Option Vorgehen :=
  uebergangsregel inkraft136_2004 urteil erfolg

/-- Art. IX Abs. 1 (BGBl. Nr. 599/1988): Urteil oder Erkenntnis erster Instanz vor dem Inkrafttreten (`inkraft`, im Artikel nicht genannt); nach Aufhebung aus den drei genannten Gründen gilt „§§ 1, 61“.
    @key art9/abs1/satz1, art9/abs1/satz2 -/
def art9_urteil (inkraft : Datum) (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) : Option Vorgehen :=
  uebergangUrteil gruendeDrei inkraft urteil erfolg

/-- Art. X (BGBl. I Nr. 134/2002): die Regel mit fünf Gründen; `inkraft` ist im Artikel nicht genannt.
    @key art10/t1/satz1, art10/t1/satz2 -/
def art10_urteil (inkraft : Datum) (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) : Option Vorgehen :=
  uebergangsregel inkraft urteil erfolg

theorem art1_beispiele :
    art1_urteil (some ⟨2004, 12, 31⟩) none = some .nichtAnzuwenden ∧
    art1_urteil (some ⟨2004, 12, 31⟩) (some .erneuerung) = some .nachParagraphen1Und61 ∧
    art1_urteil (some ⟨2004, 12, 31⟩) (some .berufungWegenStrafe) = some .nichtAnzuwenden ∧
    art1_urteil (some ⟨2005, 1, 1⟩) none = none ∧ art1_urteil none (some .einspruch) = none := by
  decide

/-- **Befund (Art. IX Abs. 1):** Die Erneuerung und der Einspruch zählen in Art. IX nicht zu den Gründen. -/
theorem art9_ohne_erneuerung :
    art9_urteil ⟨1989, 1, 1⟩ (some ⟨1988, 12, 31⟩) (some .erneuerung) = some .nichtAnzuwenden ∧
    art9_urteil ⟨1989, 1, 1⟩ (some ⟨1988, 12, 31⟩) (some .wiederaufnahme) = some .nachParagraphen1Und61 ∧
    art9_urteil ⟨1989, 1, 1⟩ (some ⟨1989, 1, 1⟩) none = none := by
  decide

/-- **Satz (jeder genannte Grund):** Bei jedem der fünf Gründe der gleich lautenden Regel (Art. 1) und der drei Gründe des Art. IX ist nach den §§ 1 und 61 vorzugehen; Einspruch und Erneuerung zählen bei Art. IX nicht. -/
theorem gruende_je_regel :
    (gruendeFuenf.all fun g => art1_urteil (some ⟨2004, 12, 31⟩) (some g) = some .nachParagraphen1Und61) = true ∧
    (gruendeDrei.all fun g => art9_urteil ⟨1989, 1, 1⟩ (some ⟨1988, 12, 31⟩) (some g) = some .nachParagraphen1Und61) = true ∧
    art1_urteil (some ⟨2004, 12, 31⟩) (some .nichtigkeitsbeschwerde) = some .nachParagraphen1Und61 ∧
    art1_urteil (some ⟨2004, 12, 31⟩) (some .berufungWegenSchuld) = some .nachParagraphen1Und61 ∧
    art1_urteil (some ⟨2004, 12, 31⟩) (some .wiederaufnahme) = some .nachParagraphen1Und61 ∧
    art9_urteil ⟨1989, 1, 1⟩ (some ⟨1988, 12, 31⟩) (some .nichtigkeitsbeschwerde) = some .nachParagraphen1Und61 ∧
    art9_urteil ⟨1989, 1, 1⟩ (some ⟨1988, 12, 31⟩) (some .berufungWegenSchuld) = some .nachParagraphen1Und61 ∧
    art9_urteil ⟨1989, 1, 1⟩ (some ⟨1988, 12, 31⟩) (some .einspruch) = some .nichtAnzuwenden := by
  decide

theorem art10_beispiele :
    art10_urteil ⟨2003, 1, 1⟩ (some ⟨2002, 12, 31⟩) (some .einspruch) = some .nachParagraphen1Und61 ∧
    art10_urteil ⟨2003, 1, 1⟩ (some ⟨2003, 1, 1⟩) (some .einspruch) = none := by
  decide

/-- **Satz (Art. 1, Stichtag):** Der letzte Tag vor dem Inkrafttreten gehört zum alten Recht, der erste Tag des Inkrafttretens nicht. -/
theorem art1_stichtag :
    art1_urteil (some ⟨2004, 12, 31⟩) none ≠ art1_urteil (some ⟨2005, 1, 1⟩) none := by
  decide

/-- **Satz (jede Novelle mit der Regel):** Ein Urteil vor dem Inkrafttreten ohne Aufhebung führt immer zu `nichtAnzuwenden`. -/
theorem regel_ohne_aufhebung (inkraft tag : Datum) (h : Datum.lt tag inkraft = true) :
    uebergangsregel inkraft (some tag) none = some .nichtAnzuwenden :=
  satz1_ohne_aufhebung gruendeFuenf inkraft tag h

/-! ### Inkrafttreten und Besonderheiten einzelner Novellen -/

/-- Art. 3 (BGBl. I Nr. 58/2000) Abs. 1: 1. August 2000. -/
def inkraft58_2000 : Datum := ⟨2000, 8, 1⟩

/-- Art. 4 (BGBl. I Nr. 19/2001) Abs. 1: Ein Teil der Bestimmungen (Art. II Z 3 und 7 bis 12) tritt mit dem der Kundmachung folgenden Tag in Kraft, der Rest mit 1. Juli 2001. `frueh` sagt, ob die Bestimmung zum früheren Teil gehört. -/
def inkraft19_2001 (kundmachung : Datum) (frueh : Bool) : Datum :=
  if frueh then Datum.plusTage kundmachung 1 else ⟨2001, 7, 1⟩

/-- Art. 4 (BGBl. I Nr. 19/2001) Abs. 3 Satz 1: Für vor dem 1. Juli 2001 anhängig gewordene Strafsachen junger Erwachsener bleibt das bisher zuständige Gericht zuständig (`some true`); für später anhängig gewordene sagt die Regel nichts (`none`). -/
def bisherZustaendig (anhaengigSeit : Option Datum) : Option Bool :=
  match anhaengigSeit with
  | none => none
  | some d => if Datum.lt d ⟨2001, 7, 1⟩ then some true else none

/-- Art. 4 (BGBl. I Nr. 98/2009) Abs. 1: Z 4 (§ 117 Abs. 5 StGB) am 1. Jänner 2010, alles Übrige am 1. September 2009. -/
def inkraft98_2009 (z4 : Bool) : Datum :=
  if z4 then ⟨2010, 1, 1⟩ else ⟨2009, 9, 1⟩

/-- Art. 5 (BGBl. I Nr. 153/1998) Abs. 1: Z 14 tritt mit dem Vertrag von Amsterdam in Kraft (im Artikel kein Datum), alles Übrige am 1. Oktober 1998. -/
def inkraft153_1998 (z14 : Bool) : Option Datum :=
  if z14 then none else some ⟨1998, 10, 1⟩

/-- Art. 5 (BGBl. I Nr. 153/1998) Abs. 3: § 58 Abs. 3 Z 3 StGB gilt auch für vor dem 1. Oktober 1998 begangene Taten, wenn die Strafbarkeit nicht erloschen ist. Fehlt eine Eingabe, bleibt es offen; trifft eine Voraussetzung nicht zu, sagt die Regel nichts (`offen`). -/
def paragraph58Z3Anwendbar (tat : Option Datum) (strafbarkeitErloschen : Wertung) : Wertung :=
  match tat with
  | none => .offen
  | some t => und (ofBool (Datum.lt t ⟨1998, 10, 1⟩)) (nicht strafbarkeitErloschen)

/-- Art. 3 (BGBl. I Nr. 106/2014) Abs. 2: Altfälle des 25. Abschnitts verjähren nicht. `ja` nur, wenn alle vier Voraussetzungen feststehen; sonst `offen` (die Regel sagt dann nichts, das heißt nicht „verjährt“). -/
def nichtVerjaehrt (tat : Option Datum) (erloschen anderweitigAusgeschlossen abschnitt25 : Wertung) : Wertung :=
  match tat with
  | none => .offen
  | some t =>
    if Datum.lt t ⟨2015, 1, 1⟩ then
      match und (und (nicht erloschen) (nicht anderweitigAusgeschlossen)) abschnitt25 with
      | .ja => .ja
      | _ => .offen
    else .offen

/-- Art. 5 (BGBl. I Nr. 159/2021) Abs. 1: Z 1 bis 5 und 8 bis 10 am 1. September 2021, Z 6 und 7 am 1. Jänner 2022. -/
def inkraft159_2021 (z6Oder7 : Bool) : Datum :=
  if z6Oder7 then ⟨2022, 1, 1⟩ else ⟨2021, 9, 1⟩

/-- Art. 5 (BGBl. I Nr. 159/2021) Abs. 2: §§ 52b und 53 Abs. 5 gelten auch für vor dem 1. Jänner 2022 begangene Taten, wenn die bedingte Entlassung nach dem 31. Dezember 2021 ausgesprochen wird (`some true`); sonst sagt die Regel nichts (`none`). -/
def paragraph52bAnwendbar (tat entlassung : Option Datum) : Option Bool :=
  match tat, entlassung with
  | some t, some e => if Datum.lt t ⟨2022, 1, 1⟩ && Datum.lt ⟨2021, 12, 31⟩ e then some true else none
  | _, _ => none

/-- Art. 2 (BGBl. I Nr. 100/2023) Abs. 1: 1. September 2023; Abs. 2: Evaluierung bis 31. Dezember 2027. -/
def inkraft100_2023 : Datum := ⟨2023, 9, 1⟩

/-- Art. 2 (BGBl. I Nr. 100/2023) Abs. 2 Satz 1: Bericht an den Nationalrat spätestens bis 30. Juni 2028; fehlt die Vorlage, bleibt es offen. -/
def berichtRechtzeitig (vorgelegt : Option Datum) : Option Bool :=
  vorgelegt.map fun d => Datum.le d ⟨2028, 6, 30⟩

/-- Art. 6 (BGBl. I Nr. 223/2022) Abs. 1: 1. März 2023. -/
def inkraft223_2022 : Datum := ⟨2023, 3, 1⟩

/-- Art. 6 (BGBl. I Nr. 223/2022) Abs. 2 Satz 1: Zum Zeitpunkt des Inkrafttretens Untergebrachte, bei denen die erstmalige Überprüfung nach dem Inkrafttreten ergibt, dass sie nach neuem Recht überhaupt nicht untergebracht werden dürften, sind unverzüglich ohne Probezeit zu entlassen: `ja`, wenn alle drei Voraussetzungen feststehen. -/
def entlassungOhneProbezeit (untergebracht pruefungNachInkraft nichtUnterzubringen : Wertung) : Wertung :=
  und (und untergebracht pruefungNachInkraft) nichtUnterzubringen

/-- Die Termine in Art. 7 (BGBl. I Nr. 105/1997) Abs. 1 und 1a. -/
inductive Teil105 where
  /-- Art. I (außer § 149d Abs. 1 Z 3 und VII. Abschnitt des XII. Hauptstücks der StPO), Art. II bis IV. -/
  | hauptteil
  /-- VII. Abschnitt des XII. Hauptstücks der StPO und Art. VI. -/
  | abschnittVII
  /-- § 149d Abs. 1 Z 3 und die darauf Bezug nehmenden Bestimmungen. -/
  | paragraph149d
  /-- Art. VII in der Fassung BGBl. I Nr. 130/2001 (Abs. 1a). -/
  | abs1a
  deriving DecidableEq, Repr

/-- Der Inkrafttretenstermin des jeweiligen Teils (Art. 7, BGBl. I Nr. 105/1997). -/
def inkraft105 : Teil105 → Datum
  | .hauptteil => ⟨1998, 1, 1⟩
  | .abschnittVII => ⟨1997, 10, 1⟩
  | .paragraph149d => ⟨1998, 7, 1⟩
  | .abs1a => ⟨2002, 1, 1⟩

/-- Art. 3 (BGBl. Nr. 527/1993) Abs. 1: 1. Oktober 1993. -/
def inkraft527_1993 : Datum := ⟨1993, 10, 1⟩

/-- Art. IX (BGBl. Nr. 599/1988) Abs. 5: Das Tilgungsgesetz in der geänderten Fassung ist auf Verurteilungen nicht anzuwenden, die vor dem 1. Jänner 1990 rechtskräftig werden (`some true`); sonst sagt Abs. 5 nichts (`none`).
    @key art9/abs5 -/
def tilgungsgesetzNichtAnzuwenden (rechtskraft : Option Datum) : Option Bool :=
  match rechtskraft with
  | none => none
  | some d => if Datum.lt d ⟨1990, 1, 1⟩ then some true else none

/-- Die Bezeichnung der Verurteilungen nach den §§ 12 und 13 im Strafregister (Abs. 6). -/
inductive Bezeichnung where
  /-- Bezeichnungen der §§ 12 und 13 des Jugendgerichtsgesetzes 1961. -/
  | jgg1961
  /-- Die neuen Bezeichnungen der §§ 12 und 13 des Bundesgesetzes (Jugendgerichtsgesetz 1988). -/
  | neu
  deriving DecidableEq, Repr

/-- Art. IX Abs. 6: Bis 31. Dezember 1989 sind Verurteilungen unter der alten Bezeichnung ersichtlich zu machen (Satz 1), ab 1. Jänner 1990 unter der neuen (Satz 2).
    @key art9/abs6/satz1, art9/abs6/satz2 -/
def bezeichnung (stichtag : Datum) : Bezeichnung :=
  if Datum.le stichtag ⟨1989, 12, 31⟩ then .jgg1961 else .neu

/-- Art. IX Abs. 7 Satz 1: Verordnungen können ab dem der Kundmachung folgenden Tag erlassen werden.
    @key art9/abs7/satz1 -/
def verordnungErlassbar (kundmachung tag : Datum) : Bool :=
  Datum.lt kundmachung tag

/-- Art. IX Abs. 7 Satz 2: Eine Verordnung darf frühestens gleichzeitig mit den Bestimmungen in Kraft treten, auf die sie sich gründet.
    @key art9/abs7/satz2 -/
def verordnungInKraftZulaessig (inkraftVerordnung inkraftGrundlage : Datum) : Bool :=
  Datum.le inkraftGrundlage inkraftVerordnung

theorem inkraft_beispiele :
    inkraft19_2001 ⟨2001, 5, 10⟩ true = ⟨2001, 5, 11⟩ ∧ inkraft19_2001 ⟨2001, 5, 10⟩ false = ⟨2001, 7, 1⟩ ∧
    inkraft98_2009 true = ⟨2010, 1, 1⟩ ∧ inkraft98_2009 false = ⟨2009, 9, 1⟩ ∧
    inkraft153_1998 true = none ∧ inkraft153_1998 false = some ⟨1998, 10, 1⟩ ∧
    inkraft159_2021 true = ⟨2022, 1, 1⟩ ∧ inkraft159_2021 false = ⟨2021, 9, 1⟩ ∧
    inkraft105 .hauptteil = ⟨1998, 1, 1⟩ ∧ inkraft105 .abschnittVII = ⟨1997, 10, 1⟩ ∧
    inkraft105 .paragraph149d = ⟨1998, 7, 1⟩ ∧ inkraft105 .abs1a = ⟨2002, 1, 1⟩ ∧
    inkraft58_2000 = ⟨2000, 8, 1⟩ ∧ inkraft100_2023 = ⟨2023, 9, 1⟩ ∧
    inkraft223_2022 = ⟨2023, 3, 1⟩ ∧ inkraft527_1993 = ⟨1993, 10, 1⟩ := by
  decide +kernel

theorem zustaendigkeit_grenzen :
    bisherZustaendig (some ⟨2001, 6, 30⟩) = some true ∧ bisherZustaendig (some ⟨2001, 7, 1⟩) = none ∧
    bisherZustaendig none = none := by
  decide

theorem paragraph58_grenzen :
    paragraph58Z3Anwendbar (some ⟨1998, 9, 30⟩) .nein = .ja ∧
    paragraph58Z3Anwendbar (some ⟨1998, 10, 1⟩) .nein = .nein ∧
    paragraph58Z3Anwendbar (some ⟨1998, 9, 30⟩) .ja = .nein ∧
    paragraph58Z3Anwendbar (some ⟨1998, 9, 30⟩) .offen = .offen ∧
    paragraph58Z3Anwendbar none .nein = .offen := by
  decide

theorem nichtVerjaehrt_grenzen :
    nichtVerjaehrt (some ⟨2014, 12, 31⟩) .nein .nein .ja = .ja ∧
    nichtVerjaehrt (some ⟨2015, 1, 1⟩) .nein .nein .ja = .offen ∧
    nichtVerjaehrt (some ⟨2014, 12, 31⟩) .ja .nein .ja = .offen ∧
    nichtVerjaehrt (some ⟨2014, 12, 31⟩) .nein .ja .ja = .offen ∧
    nichtVerjaehrt (some ⟨2014, 12, 31⟩) .nein .nein .nein = .offen ∧
    nichtVerjaehrt (some ⟨2014, 12, 31⟩) .offen .nein .ja = .offen ∧
    nichtVerjaehrt none .nein .nein .ja = .offen := by
  decide

theorem paragraph52b_grenzen :
    paragraph52bAnwendbar (some ⟨2021, 12, 31⟩) (some ⟨2022, 1, 1⟩) = some true ∧
    paragraph52bAnwendbar (some ⟨2021, 12, 31⟩) (some ⟨2021, 12, 31⟩) = none ∧
    paragraph52bAnwendbar (some ⟨2022, 1, 1⟩) (some ⟨2022, 1, 1⟩) = none ∧
    paragraph52bAnwendbar none (some ⟨2022, 1, 1⟩) = none ∧
    paragraph52bAnwendbar (some ⟨2021, 12, 31⟩) none = none := by
  decide

theorem bericht_grenzen :
    berichtRechtzeitig (some ⟨2028, 6, 30⟩) = some true ∧ berichtRechtzeitig (some ⟨2028, 7, 1⟩) = some false ∧
    berichtRechtzeitig none = none := by
  decide

theorem entlassung_beispiele :
    entlassungOhneProbezeit .ja .ja .ja = .ja ∧ entlassungOhneProbezeit .ja .ja .nein = .nein ∧
    entlassungOhneProbezeit .ja .ja .offen = .offen ∧ entlassungOhneProbezeit .nein .offen .ja = .nein := by
  decide

theorem tilgung_grenzen :
    tilgungsgesetzNichtAnzuwenden (some ⟨1989, 12, 31⟩) = some true ∧
    tilgungsgesetzNichtAnzuwenden (some ⟨1990, 1, 1⟩) = none ∧ tilgungsgesetzNichtAnzuwenden none = none := by
  decide

theorem bezeichnung_grenzen :
    bezeichnung ⟨1989, 12, 31⟩ = .jgg1961 ∧ bezeichnung ⟨1990, 1, 1⟩ = .neu := by
  decide

theorem verordnung_grenzen :
    verordnungErlassbar ⟨1988, 12, 20⟩ ⟨1988, 12, 20⟩ = false ∧ verordnungErlassbar ⟨1988, 12, 20⟩ ⟨1988, 12, 21⟩ = true ∧
    verordnungInKraftZulaessig ⟨1989, 1, 1⟩ ⟨1989, 1, 1⟩ = true ∧
    verordnungInKraftZulaessig ⟨1988, 12, 31⟩ ⟨1989, 1, 1⟩ = false := by
  decide

end AustrianLawLean.StGB.AnmerkungsartikelUebergang
