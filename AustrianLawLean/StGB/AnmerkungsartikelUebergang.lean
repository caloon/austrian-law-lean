import AustrianLawLean.StGB.UebergangStammfassung

/-!
# Anmerkungsartikel des StGB: Inkrafttreten und Übergang der Novellen

Fassung: RIS, geltende Fassung vom 13. Dezember 2026 (Gesamtfassung, abgerufen am 15. Dezember 2026), CC BY 4.0. Strafgesetzbuch (StGB, Gesetzesnummer `10002296`). Das RIS führt unter dem StGB Anmerkungsartikel, die in Novellen stehen (Inkrafttreten, Übergang, Vollziehung). Die Artikelnummer kommt in der Gesamtfassung mehrfach vor. **Dokumentnummer und Text wurden gegeneinander geprüft:** die Anmerkung am Kopf des Dokuments („Anm.: aus BGBl. …“) bestimmt die Novelle. Art. 1 (BGBl. I Nr. 136/2004), Art. 9 (BGBl. Nr. 599/1988) und Art. 10 (BGBl. I Nr. 134/2002) haben in der Gesamtfassung eine eindeutige Nummer (Schlüssel `art1`, `art9`, `art10`); bei allen übrigen trägt der Schlüssel die Dokumentnummer (`art3@NOR40166583/abs2`). In `stand.json` stehen alle mit der schlichten Nummer; die Dokumentnummer unterscheidet sie.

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

* **Sinngemäß gleich lautende Übergangsregel (`uebergangsregel`, `art1_urteil`, `art3_58_urteil`, `art4_98_urteil`, `art5_153_urteil`, `art9_urteil`, `art10_urteil`):** Elf Novellen (136/2004, 58/2000, 19/2001, 98/2009, 153/1998, 152/2004 zweimal, 56/2006, 93/2007, 109/2007, 134/2002) sagen sinngemäß dasselbe wie § 326 Abs. 2 StGB (Stammfassung): Strafbestimmungen sind nicht anzuwenden, wenn das Urteil erster Instanz vor dem Inkrafttreten gefällt wurde; nach Aufhebung aus fünf genannten Gründen gilt „§§ 1, 61“. Die Wortlaute weichen in Einzelheiten ab: 19/2001 Abs. 2 erfasst nur „Bestimmungen über Strafdrohungen und die Strafbemessung“ (`art4_19_urteil` mit der Wertung `strafrechtlich`); 153/1998 schreibt „§§ 1 und 61“; 98/2009 schreibt „Urteil erster Instanz“ ohne „in“; die Schreibweisen „Inkrafttreten“ und „In-Kraft-Treten“, „Einspruch“ und „Einspruches“ wechseln (ohne Bedeutung angenommen). Art. IX (BGBl. Nr. 599/1988) nennt nur drei Gründe und spricht von „Urteil oder Erkenntnis“. Das Modell verwendet dieselbe Funktion `uebergangUrteil` wie bei § 326; das Inkrafttreten ist nur dort im Dokument bestimmt, wo der Artikel es nennt (Art. 1, 58/2000, 98/2009, 153/1998, 19/2001), sonst ist es Parameter.
* **Art. 4 (BGBl. I Nr. 19/2001) Abs. 1:** zwei Inkrafttretenstermine (Folgetag der Kundmachung für einen Teil, 1. Juli 2001 für den Rest); `inkraft19_2001` nimmt den Kundmachungstag als Parameter.
* **Art. 4 (BGBl. I Nr. 98/2009) Abs. 1:** 1. September 2009, davon ausgenommen § 117 Abs. 5 StGB (1. Jänner 2010); `inkraft98_2009`.
* **Nichtverjährung (BGBl. I Nr. 106/2014, `nichtVerjaehrt`):** Die Regel hat vier Voraussetzungen (vor 1. Jänner 2015 begangen, Strafbarkeit nicht erloschen, Verjährung nicht aus anderem Grund ausgeschlossen, Tatbestand eines Delikts des 25. Abschnitts); fehlt eine Eingabe, bleibt das Ergebnis offen, außer eine andere Voraussetzung steht fest nicht vor. Trifft eine Voraussetzung fest nicht zu, sagt die Regel nichts (`keineAussage`), das heißt nicht „verjährt“; `offen` gibt es nur, wenn keine fest verneint wird und eine offen ist (feststehend schlägt offen). Ebenso gehen `paragraph58Z3Anwendbar`, `paragraph52bAnwendbar`, `bisherZustaendig` (mit der Wertung `jungerErwachsener` für § 46a Abs. 1 JGG) und `paragraph157aAnwendbar` mit der Aussage `gilt`, `keineAussage`, `offen` um.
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
* @nicht-modelliert art2@NOR12160279/abs2: Verweisungsregel für andere Bundesgesetze ("neue Bestimmungen" statt der alten); sie betrifft deren Wortlaut, nicht das StGB-Modell.
* @nicht-modelliert art2@NOR40254292/abs2/satz2: Inhaltsvorgabe für den Evaluierungsbericht (Anzahl der Verfahren und Entscheidungen); das Modell führt nur die Frist (Satz 1), nicht den Berichtsinhalt.
* @nicht-modelliert art4@NOR40017156/abs3/satz2: Erstreckung der Zuständigkeit auf Verfahrenshandlungen nach der Rechtskraft, ausgenommen die Erneuerung (§§ 292, 359, 362, 363a StPO); Zuständigkeit nach der StPO, das Modell führt nur Satz 1.
* @nicht-modelliert art4@NOR40017156/abs3/satz3: Ausschluss des § 28 JGG, eine Regel des JGG, nicht des StGB.
* @nicht-modelliert art7@NOR40023151/abs3: Berichtspflicht sechs Monate vor dem "Außerkrafttreten nach Abs. 1", das Abs. 1 nicht bestimmt; die Frist ist daher nicht berechenbar.
* @nicht-modelliert art7@NOR40023151/abs4: Betrauung von Bundesministern mit der Vollziehung der Art. I bis IV und VI; keine Rechtsfolge für Rechtssubjekte, das Modell führt Vollziehungsklauseln nur in `StGB.Schlussbestimmungen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: 18 Anmerkungsartikel des StGB mit Inkrafttreten und Übergang (Urteil erster Instanz, Verjährung 25. Abschnitt, § 52b, Tilgung, Strafregister) | `art1_stichtag`, `regel_ohne_aufhebung`, `nichtVerjaehrt_grenzen`, `paragraph52b_grenzen`, `novellen_alle_gruende`

namespace AustrianLawLean.StGB.AnmerkungsartikelUebergang

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen
open AustrianLawLean.StGB.UebergangStammfassung

/-- Die fünf Aufhebungsgründe der sinngemäß gleich lautenden Übergangsregel: Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme, Erneuerung des Strafverfahrens, Einspruch. -/
def gruendeFuenf : List Rechtsmittelerfolg :=
  [.nichtigkeitsbeschwerde, .berufungWegenSchuld, .wiederaufnahme, .erneuerung, .einspruch]

/-- Die drei Aufhebungsgründe in Art. IX (BGBl. Nr. 599/1988) Abs. 1: Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme. -/
def gruendeDrei : List Rechtsmittelerfolg :=
  [.nichtigkeitsbeschwerde, .berufungWegenSchuld, .wiederaufnahme]

/-- Die Übergangsregel der Novellen mit fünf Gründen (Urteil erster Instanz vor dem Inkrafttreten; Satz 2: Aufhebung); `inkraft` ist der Tag des Inkrafttretens der geänderten Bestimmungen. Für diese Novellen nennt der Artikel das Inkrafttreten nicht, es ist Parameter: Art. VI (BGBl. I Nr. 152/2004, 56/2006, 93/2007), Art. VII (BGBl. I Nr. 152/2004, 109/2007).
    @key art6@NOR40059918/t1/satz1-2, art6@NOR40077314/t1/satz1-2, art6@NOR40093019/t1/satz1-2, art7@NOR40050412/t1/satz1-2, art7@NOR40093665/t1/satz1-2 -/
def uebergangsregel (inkraft : Datum) (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) :
    Option Vorgehen :=
  uebergangUrteil gruendeFuenf inkraft urteil erfolg

/-- Art. 1 lit. B: Der Artikel tritt mit 1. Jänner 2005 in Kraft. Die lit. A desselben Satzes ist die Änderungsanweisung (die Änderungen stehen bei den geänderten Paragraphen) und nicht Inhalt des Modells.
    @key art1/t1/satz1 -/
def inkraft136_2004 : Datum := ⟨2005, 1, 1⟩

/-- Art. 1 lit. C Satz 1 und 2 (BGBl. I Nr. 136/2004): Urteil erster Instanz vor dem 1. Jänner 2005; nach Aufhebung aus einem der fünf Gründe gilt "§§ 1, 61".
    @key art1/t1/satz2, art1/t1/satz3 -/
def art1_urteil (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) : Option Vorgehen :=
  uebergangsregel inkraft136_2004 urteil erfolg

/-- Art. IX Abs. 1 (BGBl. Nr. 599/1988): Urteil oder Erkenntnis erster Instanz vor dem Inkrafttreten (`inkraft`, im Artikel nicht genannt); nach Aufhebung aus den drei genannten Gründen gilt "§§ 1, 61".
    @key art9/abs1/satz1, art9/abs1/satz2 -/
def art9_urteil (inkraft : Datum) (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) : Option Vorgehen :=
  uebergangUrteil gruendeDrei inkraft urteil erfolg

/-- Art. X (BGBl. I Nr. 134/2002): die Regel mit fünf Gründen; `inkraft` ist im Artikel nicht genannt.
    @key art10/t1/satz1, art10/t1/satz2 -/
def art10_urteil (inkraft : Datum) (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) : Option Vorgehen :=
  uebergangsregel inkraft urteil erfolg

/-- Art. 3 (BGBl. I Nr. 58/2000) Abs. 1: 1. August 2000.
    @key art3@NOR40009840/abs1 -/
def inkraft58_2000 : Datum := ⟨2000, 8, 1⟩

/-- Art. 3 (BGBl. I Nr. 58/2000) Abs. 2: Urteil erster Instanz vor dem 1. August 2000; Aufhebung aus fünf Gründen.
    @key art3@NOR40009840/abs2/satz1, art3@NOR40009840/abs2/satz2 -/
def art3_58_urteil (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) : Option Vorgehen :=
  uebergangsregel inkraft58_2000 urteil erfolg

/-- Art. 4 (BGBl. I Nr. 19/2001) Abs. 1: Ein Teil der Bestimmungen (Art. II Z 3 und 7 bis 12) tritt mit dem der Kundmachung folgenden Tag in Kraft, der Rest mit 1. Juli 2001. `frueh` sagt, ob die Bestimmung zum früheren Teil gehört.
    @key art4@NOR40017156/abs1 -/
def inkraft19_2001 (kundmachung : Datum) (frueh : Bool) : Datum :=
  if frueh then Datum.plusTage kundmachung 1 else ⟨2001, 7, 1⟩

/-- Die Folge der enger gefassten Übergangsregel (BGBl. I Nr. 19/2001 Abs. 2): keine Aussage, offen oder das Vorgehen. -/
inductive Folge where
  | keineAussage
  | offen
  | vorgehen (v : Vorgehen)
  deriving DecidableEq, Repr

/-- Art. 4 (BGBl. I Nr. 19/2001) Abs. 2: Nur die geänderten Bestimmungen "über Strafdrohungen und die Strafbemessung" sind in Strafsachen nicht anzuwenden, in denen das Urteil erster Instanz vor ihrem Inkrafttreten (`inkraft`) gefällt wurde; nach Aufhebung aus fünf Gründen gilt "§§ 1, 61". `strafrechtlich` sagt, ob die Bestimmung Strafdrohung oder Strafbemessung betrifft (Wertung des Aufrufers, Voreinstellung offen). Betrifft sie das fest nicht, sagt Abs. 2 nichts.
    @key art4@NOR40017156/abs2/satz1, art4@NOR40017156/abs2/satz2 -/
def art4_19_urteil (inkraft : Datum) (strafrechtlich : Wertung := .offen) (urteil : Option Datum)
    (erfolg : Option Rechtsmittelerfolg) : Folge :=
  match uebergangsregel inkraft urteil erfolg, strafrechtlich with
  | none, _ => .keineAussage
  | some _, .nein => .keineAussage
  | some v, .ja => .vorgehen v
  | some _, .offen => .offen

/-- Art. 4 (BGBl. I Nr. 19/2001) Abs. 3 Satz 1: Für vor dem 1. Juli 2001 anhängig gewordene Strafsachen junger Erwachsener (§ 46a Abs. 1 JGG) bleibt das bisher zuständige Gericht zuständig. `jungerErwachsener` ist eine Wertung (Voreinstellung offen); steht fest, dass es keine Strafsache eines jungen Erwachsenen ist, oder wurde sie ab dem 1. Juli 2001 anhängig, sagt die Regel nichts.
    @key art4@NOR40017156/abs3/satz1 -/
def bisherZustaendig (anhaengigSeit : Option Datum) (jungerErwachsener : Wertung := .offen) : Aussage :=
  aussageAus (und jungerErwachsener (datumVor anhaengigSeit ⟨2001, 7, 1⟩))

/-- Art. 4 (BGBl. I Nr. 98/2009) Abs. 1: Z 4 (§ 117 Abs. 5 StGB) am 1. Jänner 2010, alles Übrige am 1. September 2009.
    @key art4@NOR40110135/abs1 -/
def inkraft98_2009 (z4 : Bool) : Datum :=
  if z4 then ⟨2010, 1, 1⟩ else ⟨2009, 9, 1⟩

/-- Art. 4 (BGBl. I Nr. 98/2009) Abs. 2: Die Regel mit fünf Gründen zum jeweiligen Inkrafttreten (`z4` wie in `inkraft98_2009`).
    @key art4@NOR40110135/abs2/satz1, art4@NOR40110135/abs2/satz2 -/
def art4_98_urteil (z4 : Bool) (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) : Option Vorgehen :=
  uebergangsregel (inkraft98_2009 z4) urteil erfolg

/-- Art. 5 (BGBl. I Nr. 153/1998) Abs. 1: Z 14 tritt mit dem Vertrag von Amsterdam in Kraft (im Artikel kein Datum), alles Übrige am 1. Oktober 1998.
    @key art5@NOR12160370/abs1 -/
def inkraft153_1998 (z14 : Bool) : Option Datum :=
  if z14 then none else some ⟨1998, 10, 1⟩

/-- Art. 5 (BGBl. I Nr. 153/1998) Abs. 2: Die Regel mit fünf Gründen zum jeweiligen Inkrafttreten; für Z 14 ist das Datum im Artikel nicht genannt, die Regel sagt dann nichts (`none`).
    @key art5@NOR12160370/abs2/satz1, art5@NOR12160370/abs2/satz2 -/
def art5_153_urteil (z14 : Bool) (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) : Option Vorgehen :=
  match inkraft153_1998 z14 with
  | none => none
  | some d => uebergangsregel d urteil erfolg

/-- Art. 5 (BGBl. I Nr. 153/1998) Abs. 3: § 58 Abs. 3 Z 3 StGB gilt auch für vor dem 1. Oktober 1998 begangene Taten, wenn die Strafbarkeit nicht erloschen ist. Abs. 3 regelt nur diese Rückwirkung: Für spätere Taten oder erloschene Strafbarkeit sagt er nichts (`keineAussage`), das heißt nicht, dass die Bestimmung dort nicht gilt.
    @key art5@NOR12160370/abs3 -/
def paragraph58Z3Anwendbar (tat : Option Datum) (strafbarkeitErloschen : Wertung := .offen) : Aussage :=
  aussageAus (und (datumVor tat ⟨1998, 10, 1⟩) (nicht strafbarkeitErloschen))

/-- Art. 3 (BGBl. I Nr. 106/2014) Abs. 1: Art. 1 tritt am 1. Jänner 2015 in Kraft.
    @key art3@NOR40166583/abs1 -/
def inkraft106_2014 : Datum := ⟨2015, 1, 1⟩

/-- Art. 3 (BGBl. I Nr. 106/2014) Abs. 2: Altfälle des 25. Abschnitts verjähren nicht (`gilt`), wenn alle vier Voraussetzungen feststehen. Steht eine Voraussetzung fest nicht vor, sagt die Regel nichts (`keineAussage`, nicht "verjährt"); `offen` nur, wenn keine fest verneint wird und eine offen ist.
    @key art3@NOR40166583/abs2 -/
def nichtVerjaehrt (tat : Option Datum) (erloschen anderweitigAusgeschlossen abschnitt25 : Wertung := .offen) : Aussage :=
  aussageAus (und (und (datumVor tat inkraft106_2014) (und (nicht erloschen) (nicht anderweitigAusgeschlossen))) abschnitt25)

/-- Art. 5 (BGBl. I Nr. 159/2021) Abs. 1: Z 1 bis 5 und 8 bis 10 am 1. September 2021, Z 6 und 7 am 1. Jänner 2022.
    @key art5@NOR40235990/abs1 -/
def inkraft159_2021 (z6Oder7 : Bool) : Datum :=
  if z6Oder7 then ⟨2022, 1, 1⟩ else ⟨2021, 9, 1⟩

/-- Art. 5 (BGBl. I Nr. 159/2021) Abs. 2: §§ 52b und 53 Abs. 5 gelten auch für vor dem 1. Jänner 2022 begangene Taten, wenn die bedingte Entlassung nach dem 31. Dezember 2021 ausgesprochen wird (`gilt`); sonst sagt die Regel nichts, bei unbekannten Tagen ist es offen.
    @key art5@NOR40235990/abs2 -/
def paragraph52bAnwendbar (tat entlassung : Option Datum) : Aussage :=
  aussageAus (und (datumVor tat ⟨2022, 1, 1⟩) (datumNach entlassung ⟨2021, 12, 31⟩))

/-- Art. 2 (BGBl. I Nr. 100/2023) Abs. 1: 1. September 2023.
    @key art2@NOR40254292/abs1 -/
def inkraft100_2023 : Datum := ⟨2023, 9, 1⟩

/-- Art. 2 (BGBl. I Nr. 100/2023) Abs. 2 Satz 1: Das Ende des Evaluierungszeitraums für die Anwendung der §§ 265a, 304 Abs. 1a und 307 Abs. 1a StGB (31. Dezember 2027). -/
def evaluierungsende : Datum := ⟨2027, 12, 31⟩

/-- Art. 2 (BGBl. I Nr. 100/2023) Abs. 2 Satz 1: Bericht an den Nationalrat spätestens bis 30. Juni 2028; fehlt die Vorlage, bleibt es offen (`none`).
    @key art2@NOR40254292/abs2/satz1 -/
def berichtRechtzeitig (vorgelegt : Option Datum) : Option Bool :=
  vorgelegt.map fun d => Datum.le d ⟨2028, 6, 30⟩

/-- Art. 6 (BGBl. I Nr. 223/2022) Abs. 1: 1. März 2023.
    @key art6@NOR40250139/abs1 -/
def inkraft223_2022 : Datum := ⟨2023, 3, 1⟩

/-- Art. 6 (BGBl. I Nr. 223/2022) Abs. 2 Satz 1: Zum Zeitpunkt des Inkrafttretens Untergebrachte, bei denen die erstmalige Überprüfung nach dem Inkrafttreten ergibt, dass sie nach neuem Recht überhaupt nicht untergebracht werden dürften, sind unverzüglich ohne Probezeit zu entlassen: `ja`, wenn alle drei Voraussetzungen feststehen.
    @key art6@NOR40250139/abs2/satz1 -/
def entlassungOhneProbezeit (untergebracht pruefungNachInkraft nichtUnterzubringen : Wertung) : Wertung :=
  und (und untergebracht pruefungNachInkraft) nichtUnterzubringen

/-- Art. 6 (BGBl. I Nr. 223/2022) Abs. 2 Satz 2: Auf Betroffene, deren Unterbringung zum Inkrafttreten nach § 45 Abs. 1 StGB (BGBl. I Nr. 130/2001) bedingt nachgesehen ist, sind die §§ 157a ff StVG in der neuen Fassung anzuwenden. Das Modell führt nur die Voraussetzung (`bedingtNachgesehen`, Wertung); steht sie fest nicht vor, sagt die Regel nichts.
    @key art6@NOR40250139/abs2/satz2 -/
def paragraph157aAnwendbar (bedingtNachgesehen : Wertung := .offen) : Aussage :=
  aussageAus bedingtNachgesehen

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

/-- Der Inkrafttretenstermin des jeweiligen Teils (Art. 7, BGBl. I Nr. 105/1997).
    @key art7@NOR40023151/abs1/satz1-6, art7@NOR40023151/abs1a -/
def inkraft105 : Teil105 → Datum
  | .hauptteil => ⟨1998, 1, 1⟩
  | .abschnittVII => ⟨1997, 10, 1⟩
  | .paragraph149d => ⟨1998, 7, 1⟩
  | .abs1a => ⟨2002, 1, 1⟩

/-- Art. 2 (BGBl. Nr. 527/1993, `NOR12160279`) Abs. 1: 1. Oktober 1993.
    @key art2@NOR12160279/abs1 -/
def inkraft527_1993 : Datum := ⟨1993, 10, 1⟩

/-- Ab dem der Kundmachung folgenden Tag: Verordnungen (Art. IX Abs. 7 Satz 1, BGBl. Nr. 599/1988; Art. 7 Abs. 2, BGBl. I Nr. 105/1997) und organisatorische und personelle Maßnahmen (Art. 7 Abs. 2, BGBl. I Nr. 105/1997; Art. 4 Abs. 4, BGBl. I Nr. 19/2001) können getroffen werden. `kundmachung` ist der Tag der Kundmachung, `tag` der Tag der Maßnahme.
    @key art9/abs7/satz1, art7@NOR40023151/abs2, art4@NOR40017156/abs4 -/
def abFolgetag (kundmachung tag : Datum) : Bool :=
  Datum.lt kundmachung tag

/-- Eine Verordnung darf frühestens gleichzeitig mit den Bestimmungen in Kraft treten, auf die sie sich gründet (Art. IX Abs. 7 Satz 2, BGBl. Nr. 599/1988; Art. 7 Abs. 2 zweiter Halbsatz, BGBl. I Nr. 105/1997).
    @key art9/abs7/satz2, art7@NOR40023151/abs2 -/
def verordnungInKraftZulaessig (inkraftVerordnung inkraftGrundlage : Datum) : Bool :=
  Datum.le inkraftGrundlage inkraftVerordnung

/-- Art. IX Abs. 5 (BGBl. Nr. 599/1988): Das Tilgungsgesetz in der geänderten Fassung ist auf Verurteilungen nicht anzuwenden, die vor dem 1. Jänner 1990 rechtskräftig werden (`some true`); sonst sagt Abs. 5 nichts (`none`).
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

/-- **Satz (Art. 1, Beispiele):** Ein Urteil am 31. Dezember 2004 fällt unter die Regel (nicht anzuwenden); mit Aufhebung aus einem Grund gilt "§§ 1, 61"; eine Strafberufung hebt nicht auf; ein Urteil am 1. Jänner 2005 oder kein Urteil: keine Aussage. -/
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

/-- **Satz (jeder genannte Grund):** Bei jedem der fünf Gründe der Regel (Art. 1) und der drei Gründe des Art. IX ist nach den §§ 1 und 61 vorzugehen; Einspruch und Erneuerung zählen bei Art. IX nicht. -/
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

/-- **Satz (Art. X, Beispiele):** Ein Urteil am 31. Dezember 2002 mit Einspruch: "§§ 1, 61"; am Tag des Inkrafttretens: keine Aussage. -/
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

/-- **Satz (Novellen mit eigenem Datum):** Art. 3 (58/2000), Art. 4 (98/2009, ohne und mit Z 4) und Art. 5 (153/1998) greifen am Tag vor ihrem Inkrafttreten und nicht am Tag selbst; Z 14 der Novelle 153/1998 hat kein Datum im Artikel. -/
theorem novellen_stichtage :
    art3_58_urteil (some ⟨2000, 7, 31⟩) none = some .nichtAnzuwenden ∧ art3_58_urteil (some ⟨2000, 8, 1⟩) none = none ∧
    art4_98_urteil false (some ⟨2009, 8, 31⟩) none = some .nichtAnzuwenden ∧ art4_98_urteil false (some ⟨2009, 9, 1⟩) none = none ∧
    art4_98_urteil true (some ⟨2009, 12, 31⟩) none = some .nichtAnzuwenden ∧ art4_98_urteil true (some ⟨2010, 1, 1⟩) none = none ∧
    art5_153_urteil false (some ⟨1998, 9, 30⟩) (some .wiederaufnahme) = some .nachParagraphen1Und61 ∧
    art5_153_urteil false (some ⟨1998, 10, 1⟩) none = none ∧ art5_153_urteil true (some ⟨1990, 1, 1⟩) none = none := by
  decide

/-- **Satz (fünf Gründe bei den Novellen mit eigenem Datum):** Bei diesen Novellen zählen auch Erneuerung und Einspruch (anders als bei Art. IX). -/
theorem novellen_alle_gruende :
    art3_58_urteil (some ⟨2000, 7, 31⟩) (some .einspruch) = some .nachParagraphen1Und61 ∧
    art3_58_urteil (some ⟨2000, 7, 31⟩) (some .erneuerung) = some .nachParagraphen1Und61 ∧
    art4_98_urteil false (some ⟨2009, 8, 31⟩) (some .einspruch) = some .nachParagraphen1Und61 ∧
    art5_153_urteil false (some ⟨1998, 9, 30⟩) (some .erneuerung) = some .nachParagraphen1Und61 ∧
    art4_19_urteil ⟨2001, 7, 1⟩ .ja (some ⟨2001, 6, 30⟩) (some .einspruch) = .vorgehen .nachParagraphen1Und61 := by
  decide

/-- **Satz (Art. 4, 19/2001, enger Bereich):** Nur für Strafdrohung und Strafbemessung greift die Regel; betrifft die Bestimmung das fest nicht, sagt Abs. 2 nichts; ist es offen, bleibt es offen; ohne Urteil vor dem Inkrafttreten sagt die Regel nichts, auch wenn der Bereich offen ist. -/
theorem art4_19_bereich :
    art4_19_urteil ⟨2001, 7, 1⟩ .ja (some ⟨2001, 6, 30⟩) none = .vorgehen .nichtAnzuwenden ∧
    art4_19_urteil ⟨2001, 7, 1⟩ .ja (some ⟨2001, 6, 30⟩) (some .wiederaufnahme) = .vorgehen .nachParagraphen1Und61 ∧
    art4_19_urteil ⟨2001, 7, 1⟩ .nein (some ⟨2001, 6, 30⟩) none = .keineAussage ∧
    art4_19_urteil ⟨2001, 7, 1⟩ .offen (some ⟨2001, 6, 30⟩) none = .offen ∧
    art4_19_urteil ⟨2001, 7, 1⟩ (urteil := some ⟨2001, 6, 30⟩) (erfolg := none) = .offen ∧
    art4_19_urteil ⟨2001, 7, 1⟩ .offen (some ⟨2001, 7, 1⟩) none = .keineAussage ∧
    art4_19_urteil ⟨2001, 7, 1⟩ .ja none none = .keineAussage := by
  decide

/-- **Satz (Inkrafttreten, Beispiele):** Zeitpunkte nach Teil, Kundmachungstag und Z-Gruppe. -/
theorem inkraft_beispiele :
    inkraft19_2001 ⟨2001, 5, 10⟩ true = ⟨2001, 5, 11⟩ ∧ inkraft19_2001 ⟨2001, 5, 10⟩ false = ⟨2001, 7, 1⟩ ∧
    inkraft98_2009 true = ⟨2010, 1, 1⟩ ∧ inkraft98_2009 false = ⟨2009, 9, 1⟩ ∧
    inkraft153_1998 true = none ∧ inkraft153_1998 false = some ⟨1998, 10, 1⟩ ∧
    inkraft159_2021 true = ⟨2022, 1, 1⟩ ∧ inkraft159_2021 false = ⟨2021, 9, 1⟩ ∧
    inkraft105 .hauptteil = ⟨1998, 1, 1⟩ ∧ inkraft105 .abschnittVII = ⟨1997, 10, 1⟩ ∧
    inkraft105 .paragraph149d = ⟨1998, 7, 1⟩ ∧ inkraft105 .abs1a = ⟨2002, 1, 1⟩ ∧
    inkraft58_2000 = ⟨2000, 8, 1⟩ ∧ inkraft100_2023 = ⟨2023, 9, 1⟩ ∧ inkraft106_2014 = ⟨2015, 1, 1⟩ ∧
    inkraft223_2022 = ⟨2023, 3, 1⟩ ∧ inkraft527_1993 = ⟨1993, 10, 1⟩ ∧ evaluierungsende = ⟨2027, 12, 31⟩ := by
  decide +kernel

/-- **Satz (Art. 4, 19/2001 Abs. 3, Zuständigkeit):** Vor dem 1. Juli 2001 anhängig und junger Erwachsener: das bisher zuständige Gericht (`gilt`); ab dem 1. Juli 2001 oder fest kein junger Erwachsener: keine Aussage; offene Wertung: offen; unbekannter Tag: offen. -/
theorem zustaendigkeit_grenzen :
    bisherZustaendig (some ⟨2001, 6, 30⟩) .ja = .gilt ∧ bisherZustaendig (some ⟨2001, 7, 1⟩) .ja = .keineAussage ∧
    bisherZustaendig (some ⟨2001, 6, 30⟩) .nein = .keineAussage ∧ bisherZustaendig (some ⟨2001, 6, 30⟩) .offen = .offen ∧
    bisherZustaendig (some ⟨2001, 6, 30⟩) = .offen ∧ bisherZustaendig none .ja = .offen ∧
    bisherZustaendig none .nein = .keineAussage := by
  decide

/-- **Satz (Art. 5, 153/1998 Abs. 3, § 58 Abs. 3 Z 3):** Vor dem 1. Oktober 1998 begangen und Strafbarkeit nicht erloschen: gilt; ab dem 1. Oktober 1998 oder erloschen: keine Aussage; Tag oder Wertung unbekannt: offen. -/
theorem paragraph58_grenzen :
    paragraph58Z3Anwendbar (some ⟨1998, 9, 30⟩) .nein = .gilt ∧
    paragraph58Z3Anwendbar (some ⟨1998, 10, 1⟩) .nein = .keineAussage ∧
    paragraph58Z3Anwendbar (some ⟨1998, 9, 30⟩) .ja = .keineAussage ∧
    paragraph58Z3Anwendbar (some ⟨1998, 9, 30⟩) .offen = .offen ∧
    paragraph58Z3Anwendbar (some ⟨1998, 9, 30⟩) = .offen ∧ paragraph58Z3Anwendbar none .nein = .offen ∧ paragraph58Z3Anwendbar none .ja = .keineAussage ∧
    paragraph58Z3Anwendbar (some ⟨1998, 10, 1⟩) .offen = .keineAussage := by
  decide

/-- **Satz (Art. 3, 106/2014 Abs. 2):** Alle vier Voraussetzungen: gilt; Tat ab 2015, erloschene Strafbarkeit, anderweitiger Ausschluss oder fest kein Abschnitt 25: keine Aussage (auch bei offenen übrigen Eingaben); nur offene Eingaben: offen. -/
theorem nichtVerjaehrt_grenzen :
    nichtVerjaehrt (some ⟨2014, 12, 31⟩) .nein .nein .ja = .gilt ∧
    nichtVerjaehrt (some ⟨2015, 1, 1⟩) .nein .nein .ja = .keineAussage ∧
    nichtVerjaehrt (some ⟨2014, 12, 31⟩) .ja .nein .ja = .keineAussage ∧
    nichtVerjaehrt (some ⟨2014, 12, 31⟩) .nein .ja .ja = .keineAussage ∧
    nichtVerjaehrt (some ⟨2014, 12, 31⟩) .nein .nein .nein = .keineAussage ∧
    nichtVerjaehrt (some ⟨2014, 12, 31⟩) .offen .nein .ja = .offen ∧
    nichtVerjaehrt (some ⟨2015, 1, 1⟩) .offen .offen .offen = .keineAussage ∧
    nichtVerjaehrt (some ⟨2014, 12, 31⟩) = .offen ∧ nichtVerjaehrt (some ⟨2014, 12, 31⟩) .nein .nein = .offen ∧
    nichtVerjaehrt none .nein .nein .ja = .offen := by
  decide

/-- **Satz (Art. 5, 159/2021 Abs. 2, §§ 52b, 53 Abs. 5):** Tat vor dem 1. Jänner 2022 und Entlassung nach dem 31. Dezember 2021: gilt; sonst keine Aussage; unbekannte Tage: offen. -/
theorem paragraph52b_grenzen :
    paragraph52bAnwendbar (some ⟨2021, 12, 31⟩) (some ⟨2022, 1, 1⟩) = .gilt ∧
    paragraph52bAnwendbar (some ⟨2021, 12, 31⟩) (some ⟨2021, 12, 31⟩) = .keineAussage ∧
    paragraph52bAnwendbar (some ⟨2022, 1, 1⟩) (some ⟨2022, 1, 1⟩) = .keineAussage ∧
    paragraph52bAnwendbar none (some ⟨2022, 1, 1⟩) = .offen ∧
    paragraph52bAnwendbar (some ⟨2021, 12, 31⟩) none = .offen ∧
    paragraph52bAnwendbar (some ⟨2022, 1, 1⟩) none = .keineAussage := by
  decide

/-- **Satz (Art. 2, 100/2023 Abs. 2 Satz 1):** Der Bericht ist bis zum 30. Juni 2028 vorzulegen; am 30. Juni 2028 rechtzeitig, am 1. Juli 2028 nicht; ohne Angabe offen. -/
theorem bericht_grenzen :
    berichtRechtzeitig (some ⟨2028, 6, 30⟩) = some true ∧ berichtRechtzeitig (some ⟨2028, 7, 1⟩) = some false ∧
    berichtRechtzeitig none = none := by
  decide

/-- **Satz (Art. 6, 223/2022 Abs. 2):** Satz 1 gilt nur bei allen drei Voraussetzungen (Kleene-Konjunktion); Satz 2 nur bei bedingter Nachsicht. -/
theorem entlassung_beispiele :
    entlassungOhneProbezeit .ja .ja .ja = .ja ∧ entlassungOhneProbezeit .ja .ja .nein = .nein ∧
    entlassungOhneProbezeit .ja .ja .offen = .offen ∧ entlassungOhneProbezeit .nein .offen .ja = .nein ∧
    paragraph157aAnwendbar .ja = .gilt ∧ paragraph157aAnwendbar .nein = .keineAussage ∧ paragraph157aAnwendbar = .offen := by
  decide

/-- **Satz (Art. IX Abs. 5):** Rechtskraft am 31. Dezember 1989: Tilgungsgesetz nicht anzuwenden; am 1. Jänner 1990 oder ohne Angabe: keine Aussage. -/
theorem tilgung_grenzen :
    tilgungsgesetzNichtAnzuwenden (some ⟨1989, 12, 31⟩) = some true ∧
    tilgungsgesetzNichtAnzuwenden (some ⟨1990, 1, 1⟩) = none ∧ tilgungsgesetzNichtAnzuwenden none = none := by
  decide

/-- **Satz (Art. IX Abs. 6):** Am 31. Dezember 1989 gilt die alte, am 1. Jänner 1990 die neue Bezeichnung. -/
theorem bezeichnung_grenzen :
    bezeichnung ⟨1989, 12, 31⟩ = .jgg1961 ∧ bezeichnung ⟨1990, 1, 1⟩ = .neu := by
  decide

/-- **Satz (Art. IX Abs. 7, Art. 7 Abs. 2):** Am Kundmachungstag selbst noch nicht, ab dem Folgetag; eine Verordnung nicht vor ihrer Grundlage in Kraft. -/
theorem verordnung_grenzen :
    abFolgetag ⟨1988, 12, 20⟩ ⟨1988, 12, 20⟩ = false ∧ abFolgetag ⟨1988, 12, 20⟩ ⟨1988, 12, 21⟩ = true ∧
    verordnungInKraftZulaessig ⟨1989, 1, 1⟩ ⟨1989, 1, 1⟩ = true ∧
    verordnungInKraftZulaessig ⟨1988, 12, 31⟩ ⟨1989, 1, 1⟩ = false := by
  decide

end AustrianLawLean.StGB.AnmerkungsartikelUebergang
