import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.VwGG.Eingabengebuehr

/-!
# Elektronischer Rechtsverkehr beim Verwaltungsgerichtshof (§§ 72 bis 76 VwGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Verwaltungsgerichtshofgesetz 1985 (VwGG, Gesetzesnummer `10000795`): § 72 (`NOR40189081`), § 73 (`NOR40148149`), § 74 (`NOR40189082`), § 75 (`NOR40148151`), § 76 (`NOR40189083`).

Zitate:
* **§ 72 VwGG:**
  * § 72 Abs 1 Satz 1: „Die Schriftsätze können auch im Weg des nach diesem Unterabschnitt eingerichteten elektronischen Rechtsverkehrs wirksam eingebracht werden.“
  * § 72 Abs 1 Satz 2: „Anstelle schriftlicher Ausfertigungen der Erledigungen sowie anstelle von Gleichschriften von Eingaben, die elektronisch eingebracht worden sind, kann der Verwaltungsgerichtshof die darin enthaltenen Daten im Weg des elektronischen Rechtsverkehrs übermitteln.“
  * § 72 Abs 2: „Ist die Zustellung im elektronischen Rechtsverkehr nach den folgenden Bestimmungen nicht möglich, kann sie auch über elektronische Zustelldienste nach den Bestimmungen des 3. Abschnittes des Zustellgesetzes – ZustG, BGBl. Nr. 200/1982, erfolgen.“
* **§ 73 VwGG:**
  * § 73 Satz 1: „Der Präsident hat nach Anhörung der Vollversammlung nach Maßgabe der technischen und organisatorischen Möglichkeiten sowie unter Bedachtnahme auf eine einfache und sparsame Verwaltung und eine Sicherung vor Missbrauch die nähere Vorgangsweise bei der elektronischen Einbringung von Schriftsätzen und Übermittlung von Ausfertigungen von Erledigungen des Verwaltungsgerichtshofes durch Verordnung zu regeln.“
  * § 73 Satz 2: „Dazu gehören insbesondere die zulässigen elektronischen Formate und Signaturen, die Regelungen für die Ausgestaltung der automationsunterstützt hergestellten Ausfertigungen einschließlich der technischen Vorgaben für die Amtssignatur und deren Überprüfung sowie Bestimmungen über den Anschriftcode.“
  * § 73 Satz 3: „In der Verordnung kann vorgeschrieben werden, dass sich der Einbringer einer Übermittlungsstelle zu bedienen hat.“
  * § 73 Satz 4: „Diese Verordnung hat nach Maßgabe der technischen und organisatorischen Möglichkeiten den Zeitpunkt zu bestimmen, ab dem Schriftsätze und Ausfertigungen von Erledigungen im Weg des elektronischen Rechtsverkehrs eingebracht bzw. übermittelt werden können.“
* **§ 74 VwGG:**
  * § 74 Abs 1 Satz 1: „Soweit dies in der Verordnung gemäß § 73 angeordnet ist,“
  * § 74 Abs 1 Z 1: „sind die Schriftsätze mit einer geeigneten elektronischen Signatur zu unterschreiben;“
  * § 74 Abs 1 Z 2: „kann auch ein anderes sicheres Verfahren, das die Authentizität und die Integrität des übermittelten elektronischen Dokuments sicherstellt, angewandt werden;“
  * § 74 Abs 1 Z 3: „sind Beilagen zu elektronisch eingebrachten Schriftsätzen in Form von elektronischen Urkunden (Urschriften oder elektronischen Abschriften von Papierurkunden) anzuschließen.“
  * § 74 Abs 2 Satz 1: „Die Ausfertigungen von Erledigungen des Verwaltungsgerichtshofes, die im elektronischen Rechtsverkehr übermittelt werden sollen, sind mit der Amtssignatur des Verwaltungsgerichtshofes (§§ 19 und 20 des E-Government-Gesetzes – E-GovG, BGBl. I Nr. 10/2004), zu versehen, soweit dies in der Verordnung nach § 73 vorgesehen ist.“
  * § 74 Abs 2 Satz 2: „Die Bestimmungen des Signatur- und Vertrauensdienstegesetzes – SVG, BGBl. I Nr. 50/2016, und der Verordnung (EU) Nr. 910/2014 über elektronische Identifizierung und Vertrauensdienste für elektronische Transaktionen im Binnenmarkt und zur Aufhebung der Richtlinie 1999/93/EG, ABl. Nr. L 257 vom 28.08.2014 S. 73, in der Fassung der Berichtigung ABl. Nr. L 155 vom 14.06.2016 S. 44, sind sinngemäß anzuwenden.“
  * § 74 Abs 3 Satz 1: „Nach Maßgabe der technischen Möglichkeiten sind Rechtsanwälte sowie Steuerberater und Wirtschaftsprüfer zur Teilnahme am elektronischen Rechtsverkehr verpflichtet.“
  * § 74 Abs 3 Satz 2: „Ein Verstoß gegen diese Vorschrift wird wie ein Formmangel behandelt, der zu verbessern ist.“
* **§ 75 VwGG:**
  * § 75 Abs 1 Satz 1: „Schriftsätze, die im Weg des elektronischen Rechtsverkehrs eingebracht werden, gelten als beim Verwaltungsgerichtshof eingebracht, wenn ihre Daten zur Gänze bei der Bundesrechenzentrum GmbH eingelangt sind.“
  * § 75 Abs 1 Satz 2: „Ist vorgesehen, dass die Schriftsätze über eine Übermittlungsstelle zu leiten sind (§ 73), und sind sie auf diesem Weg bei der Bundesrechenzentrum GmbH tatsächlich zur Gänze eingelangt, so gelten sie als beim Verwaltungsgerichtshof mit demjenigen Zeitpunkt eingebracht, an dem die Übermittlungsstelle dem Einbringer rückgemeldet hat, dass sie die Daten des Schriftsatzes zur Weiterleitung an die Bundesrechenzentrum GmbH übernommen hat.“
  * § 75 Abs 2: „Als Zustellungszeitpunkt elektronisch übermittelter Ausfertigungen von Erledigungen des Verwaltungsgerichtshofes und Eingaben (§ 72 Abs. 1) gilt jeweils der auf das Einlangen in den elektronischen Verfügungsbereich des Empfängers folgende Werktag, wobei Samstage nicht als Werktage gelten.“
* **§ 76 VwGG:**
  * § 76: „Im Übrigen sind die §§ 89a bis 89g GOG sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz (OGH) und VwGH, mit Text, erste 10 Treffer je Paragraph (VwGH: § 72 5 Treffer, § 73 5, § 74 4, § 75 11, § 76 2; OGH: kein Treffer; mehr als zehn: nur die ersten zehn gesichtet, im Wortlaut gelesen sind die genannten; VfGH nicht abgefragt). Im Modell:
* **§ 74 Abs 3, VwGH Ra 2016/16/0080, 22. 11. 2016** (`ECLI:AT:VWGH:2016:RA2016160080.L01`): »müssen den Elektronischen Rechtsverkehr - nach Maßgabe der technischen Möglichkeiten - zwingend verwenden«. Im Modell `formmangel`.
* **§ 74 Abs 3, VwGH Ra 2016/16/0080, 22. 11. 2016** (`ECLI:AT:VWGH:2016:RA2016160080.L04`): »ist kraft der Fiktion der Zurückziehung der Revision (§ 34 Abs. 2 VwGG) das Verfahren gemäß § 33 Abs. 1 VwGG einzustellen«, wenn der Verstoß innerhalb der gesetzten Frist nicht verbessert wird. Im Modell `einstellung`.
* **§§ 72 bis 76, VwGH Ra 2016/16/0080, 22. 11. 2016** (`ECLI:AT:VWGH:2016:RA2016160080.L02`): »Der vierte Unterabschnitt (§§ 72 bis 76) des VwGG ist lediglich auf jene Schriftsätze anzuwenden, welche unmittelbar beim Verwaltungsgerichtshof einzubringen sind.« Im Modell die Eingabe, ob der Schriftsatz unmittelbar beim Gerichtshof einzubringen ist, von `anwendbar`.
* **§§ 72, 73, VwGH Ra 2014/01/0180, 17. 3. 2015** (`ECLI:AT:VWGH:2015:RA2014010180.L01`): »ist E-Mail keine zulässige Form der elektronischen Einbringung von Schriftsätzen im Sinne dieser Verordnung«. Im Modell `wirksam` (die Verordnung bestimmt die zulässigen Wege).
* **§ 75 Abs 2, VwGH Ra 2016/01/0289, 13. 6. 2017** (`ECLI:AT:VWGH:2017:RA2016010289.L02`): »Eine Rechtsgrundlage für eine Zustellung eines Bescheides im Weg der "Teilnehmer-Direktzustellung" ist im Fall der Bestellung eines Verfahrenshelfers durch den Ausschuss der Rechtsanwaltskammer nicht ersichtlich.« Im Modell nicht gerechnet (der Zustellungszeitpunkt des § 75 Abs 2 gilt nur für Ausfertigungen des Gerichtshofes und Eingaben).
* **§ 75 Abs 1, VwGH Ra 2015/06/0107, 25. 5. 2016** (`ECLI:AT:VWGH:2016:RA2015060107.L01.1`): »liegt ein Grund für die Wiederaufnahme des Verfahrens hinsichtlich des Kostenausspruches vor«, wenn die Revisionsbeantwortung fristgerecht im elektronischen Rechtsverkehr eingebracht, vom Bundesrechenzentrum aber verspätet übermittelt wurde. Im Modell nicht gerechnet (Wiederaufnahme).
* **§ 73, VwGH Ra 2019/16/0110, 12. 11. 2019** (`ECLI:AT:VWGH:2019:RA2019160110.L02`): »ist für die Eingabe im elektronischen Rechtsverkehr maßgeblich, was - insoweit vergleichbar mit dem Briefumschlag bei Einbringen im Postverkehr - in der "Eingabemaske" als Adressat eingetragen wird«. Im Modell nicht gerechnet (Adressat).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 74 Abs 3 Satz 2: Der Verstoß „wird wie ein Formmangel behandelt, der zu verbessern ist“; die Rechtsprechung ergänzt, dass bei unterlassener Verbesserung das Verfahren einzustellen ist (`einstellung`). Das Modell führt beides getrennt.
* § 75 Abs 2: „Werktag“ ist nicht erklärt; das Modell nimmt Sonn- und Feiertage als Nicht-Werktage an und sagt es mit dem Feiertagskalender als Eingabe.
* § 72 Abs 2: Ob die Zustellung über Zustelldienste auch möglich ist, wenn der elektronische Rechtsverkehr möglich wäre, sagt der Text nicht (`zustelldienstMoeglich` liefert dann `none`).

## Befunde

* **Zeitpunkt der Einbringung (`einbringung_beispiele`):** Maßgeblich ist das vollständige Einlangen bei der Bundesrechenzentrum GmbH; bei vorgesehener Übermittlungsstelle der Zeitpunkt der Rückmeldung; fehlt die Rückmeldung, gilt das Einlangen; ohne vollständiges Einlangen gilt nichts.
* **Zustellungszeitpunkt (`zustellung_beispiele`, `zustellung_ist_werktag`):** Der auf das Einlangen folgende Werktag; Samstage und freie Tage werden übersprungen (Freitag auf Montag, Feiertag am Montag auf Dienstag). Der Zustellungstag ist immer ein Werktag; findet sich innerhalb der Zählschranke von vierzehn Tagen keiner, gibt es kein Ergebnis (`zustellung_schranke`).
* **Gebührenschuld bei elektronischer Einbringung (`schuld_ueber_erv`):** Die Rückmeldung der Übermittlungsstelle am 30. 6. 2025 bestimmt den Einbringungszeitpunkt und damit den Satz von 240 Euro, obwohl die Daten erst am 1. 7. bei der Bundesrechenzentrum GmbH einlangen.
* **Formmangel der Teilnehmer (`formmangel_beispiele`):** Wer verpflichtet ist und den elektronischen Rechtsverkehr nicht nutzt, begeht einen Formmangel; ist offen, ob die Verpflichtung besteht, ist der Formmangel offen (`formmangel_monoton`); wer ihn nutzt, hat keinen (`formmangel_feststehend_schlaegt_offen`).
* **Einstellung (`einstellung_beispiele`):** Erst wenn der Formmangel nicht innerhalb der Frist verbessert wird.

**Annahmen:**
* Die Verordnung nach § 73 wird als Eingabe geführt (`Verordnung`); der Inhalt der Verordnung des Präsidenten ist nicht Gegenstand des Modells.
* „Nach Maßgabe der technischen Möglichkeiten“ ist ein unbestimmter Rechtsbegriff und als Wertung eingegeben, Voreinstellung offen.
* Feiertage sind eine Eingabe des Aufrufers.

## Nicht modelliert

* @nicht-modelliert p72/abs1/satz2: Ermächtigung des Gerichtshofes, Ausfertigungen im elektronischen Rechtsverkehr zu übermitteln. Es ist eine Kann-Vorschrift im Ermessen des Gerichtshofes ohne genannte Voraussetzung; das Modell rechnet nicht, ob er davon Gebrauch macht (ob der Weg verfügbar ist, steht in `ervVerfuegbar`).
* @nicht-modelliert p73/t1/satz1: Verordnungsermächtigung des Präsidenten mit Ermessens- und Verwaltungsmaßstäben (einfache und sparsame Verwaltung); der Inhalt der Verordnung ist Eingabe.
* @nicht-modelliert p73/t1/satz2: Aufzählung des Verordnungsinhalts (Formate, Signaturen, Anschriftcode) ohne eigene Rechtsfolge.
* @nicht-modelliert p74/abs2/satz2: Verweis auf das Signatur- und Vertrauensdienstegesetz und die eIDAS-Verordnung; keine eigene Rechenregel.
* @nicht-modelliert p76/t1: Verweis auf die §§ 89a bis 89g GOG; diese Bestimmungen sind nicht Teil dieses Gesetzes.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 72 bis 76 VwGG (elektronischer Rechtsverkehr: Wege, Verordnung, Signatur, Teilnahmepflicht, Einbringungs- und Zustellungszeitpunkt), VwGH Ra 2016/16/0080, Ra 2014/01/0180 | `formmangel_monoton`, `formmangel_feststehend_schlaegt_offen`, `zustellung_ist_werktag`, `schuld_ueber_erv`, `einbringung_beispiele`, `einstellung_beispiele`

namespace AustrianLawLean.VwGG.ElektronischerRechtsverkehr

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-! ## § 72 und § 73: Wege und Verordnung -/

/-- Die Wege, auf denen ein Schriftsatz beim Gerichtshof ankommen kann. -/
inductive Weg where
  /-- Papier, Post oder Überreichung. -/
  | papier
  /-- Elektronischer Rechtsverkehr nach diesem Unterabschnitt. -/
  | erv
  /-- E-Mail. -/
  | email
  deriving DecidableEq, Repr

/-- Die Verordnung nach § 73: was sie für die Einbringung vorschreibt.
@key p73/t1/satz3 -/
structure Verordnung where
  /-- Die Verordnung schreibt eine Übermittlungsstelle vor (§ 73 Satz 3). -/
  uebermittlungsstelle : Bool
  /-- Schriftsätze sind mit einer geeigneten elektronischen Signatur zu unterschreiben (§ 74 Abs 1 Z 1). -/
  signaturPflicht : Bool
  /-- Beilagen sind als elektronische Urkunden anzuschließen (§ 74 Abs 1 Z 3). -/
  beilagenElektronisch : Bool
  /-- Die Ausfertigungen sind mit der Amtssignatur zu versehen (§ 74 Abs 2 Satz 1). -/
  amtssignatur : Bool
  /-- E-Mail ist als Weg zugelassen. -/
  emailZugelassen : Bool

/-- Die Verordnung des Präsidenten (VwGH-EVV 2015) lässt E-Mail nicht zu (Ra 2014/01/0180). -/
def evv2015 : Verordnung :=
  { uebermittlungsstelle := true, signaturPflicht := true, beilagenElektronisch := true, amtssignatur := true,
    emailZugelassen := false }

/-- Ob ein Schriftsatz auf dem Weg wirksam eingebracht werden kann: Papier und elektronischer Rechtsverkehr ja; E-Mail nur,
wenn die Verordnung sie zulässt.
@key p72/abs1/satz1 -/
def wirksam (v : Verordnung) : Weg → Bool
  | .papier => true
  | .erv => true
  | .email => v.emailZugelassen

/-- Ob eine Zustellung über elektronische Zustelldienste möglich ist: Ist der elektronische Rechtsverkehr nicht möglich, ja;
ist er möglich, sagt § 72 Abs 2 nichts (`none`).
@key p72/abs2 -/
def zustelldienstMoeglich (ervMoeglich : Bool) : Option Bool :=
  if ervMoeglich then none else some true

/-- Ob der elektronische Rechtsverkehr am Tag zur Verfügung steht: ab dem von der Verordnung bestimmten Zeitpunkt; ohne
Bestimmung ist es offen (`none`).
@key p73/t1/satz4 -/
def ervVerfuegbar (stichtag : Option Datum) (tag : Datum) : Option Bool :=
  stichtag.map fun s => Datum.le s tag

/-- Ob der vierte Unterabschnitt anzuwenden ist: nur auf Schriftsätze, die unmittelbar beim Gerichtshof einzubringen sind
(Ra 2016/16/0080). -/
def anwendbar (unmittelbarBeimGerichtshof : Bool) : Bool := unmittelbarBeimGerichtshof

/-! ## § 74: Signatur, Beilagen, Teilnehmerpflicht -/

/-- Wie ein Schriftsatz im elektronischen Rechtsverkehr beschaffen ist. -/
structure Einbringung where
  /-- Mit geeigneter elektronischer Signatur unterschrieben. -/
  signiert : Bool
  /-- Ein anderes sicheres Verfahren, das Authentizität und Integrität sicherstellt, wurde angewandt. -/
  andersGesichert : Bool
  /-- Die Beilagen sind elektronische Urkunden. -/
  beilagenElektronisch : Bool

/-- Die Mängel eines elektronisch eingebrachten Schriftsatzes. -/
inductive Mangel where
  /-- Weder Signatur noch ein anderes sicheres Verfahren. -/
  | signatur
  /-- Beilagen nicht als elektronische Urkunden. -/
  | beilagen
  deriving DecidableEq, Repr

/-- Die Mängel nach der Verordnung: Signatur nur, soweit angeordnet und wenn weder Signatur noch anderes sicheres Verfahren
vorliegt; Beilagen nur, soweit angeordnet.
@key p74/abs1/satz1
@key p74/abs1/z1
@key p74/abs1/z2
@key p74/abs1/z3 -/
def maengel (v : Verordnung) (e : Einbringung) : List Mangel :=
  (if v.signaturPflicht && !e.signiert && !e.andersGesichert then [Mangel.signatur] else []) ++
  (if v.beilagenElektronisch && !e.beilagenElektronisch then [Mangel.beilagen] else [])

/-- Ob die Ausfertigung die verlangte Amtssignatur hat: nur soweit die Verordnung sie vorsieht.
@key p74/abs2/satz1 -/
def ausfertigungMangelfrei (v : Verordnung) (mitAmtssignatur : Bool) : Bool :=
  !v.amtssignatur || mitAmtssignatur

/-- Die Berufsgruppen des Abs 3 und die übrigen Einbringer. -/
inductive Einbringer where
  | rechtsanwalt
  | steuerberater
  | wirtschaftspruefer
  /-- Nicht in Abs 3 genannt: Abs 3 regelt die Pflicht für sie nicht. -/
  | andere
  deriving DecidableEq, Repr

/-- Ob der Einbringer zur Teilnahme verpflichtet ist: Rechtsanwälte, Steuerberater und Wirtschaftsprüfer nach Maßgabe der
technischen Möglichkeiten (eine Wertung); für andere regelt es Abs 3 nicht (offen).
@key p74/abs3/satz1 -/
def teilnahmepflicht (moeglich : Wertung) : Einbringer → Wertung
  | .andere => .offen
  | _ => moeglich

/-- Ob ein Formmangel vorliegt: Wer den elektronischen Rechtsverkehr nutzt, begeht keinen; sonst richtet es sich nach der
Pflicht. Ein Verstoß wird wie ein Formmangel behandelt, der zu verbessern ist.
@key p74/abs3/satz2 -/
def formmangel (pflicht : Wertung) (nutztErv : Bool) : Wertung :=
  if nutztErv then .nein else pflicht

/-- Ob das Verfahren einzustellen ist: nur bei einem Formmangel, der in der Frist nicht verbessert wurde
(Ra 2016/16/0080, § 33 Abs 1, § 34 Abs 2). -/
def einstellung (mangel : Wertung) (fristUngenutzt : Bool) : Wertung :=
  Wertung.und mangel (Wertung.ofBool fristUngenutzt)

/-! ## § 75: Zeitpunkte -/

/-- Der Zeitpunkt der Einbringung: nur bei vollständigem Einlangen bei der Bundesrechenzentrum GmbH; bei einer
Übermittlungsstelle der Zeitpunkt ihrer Rückmeldung, fehlt sie, das Einlangen; sonst keiner (`none`).
@key p75/abs1/satz1
@key p75/abs1/satz2 -/
def eingebrachtAm (v : Verordnung) (zurGaenzeEingelangt : Bool) (einlangen : Datum) (rueckmeldung : Option Datum) :
    Option Datum :=
  if zurGaenzeEingelangt then
    if v.uebermittlungsstelle then some (rueckmeldung.getD einlangen) else some einlangen
  else none

/-- Ob der Werktag ist: weder Samstag noch Sonntag noch Feiertag (Samstage gelten nicht als Werktage). -/
def werktag (feiertag : Datum → Bool) (d : Datum) : Bool :=
  decide (d.wochentag < 5) && !feiertag d

/-- Der nächste Werktag nach `d`, mit Zählschranke gegen Endlosschleifen; ist sie erschöpft, gibt es kein Ergebnis (`none`), nicht
einen Nicht-Werktag. -/
def naechsterWerktag (feiertag : Datum → Bool) : Nat → Datum → Option Datum
  | 0, _ => none
  | n + 1, d => if werktag feiertag d.folgetag then some d.folgetag else naechsterWerktag feiertag n d.folgetag

/-- Der Zustellungszeitpunkt: der auf das Einlangen im Verfügungsbereich folgende Werktag (`none`, wenn innerhalb von vierzehn Tagen
keiner liegt).
@key p75/abs2 -/
def zustellungstag (feiertag : Datum → Bool) (einlangen : Datum) : Option Datum :=
  naechsterWerktag feiertag 14 einlangen

/-- Ob die Frist mit der Einbringung gewahrt ist (`none`, wenn nichts als eingebracht gilt). -/
def fristGewahrt (frist : Datum) (eingebracht : Option Datum) : Option Bool :=
  eingebracht.map fun d => Datum.le d frist

/-! ## Beispiele und Sätze -/

/-- Beispiel (alle Wege): Papier und ERV wirksam, E-Mail nach der Verordnung 2015 nicht. -/
theorem wirksam_beispiele :
    wirksam evv2015 .papier = true ∧ wirksam evv2015 .erv = true ∧ wirksam evv2015 .email = false ∧
    wirksam { evv2015 with emailZugelassen := true } .email = true := by
  decide

/-- Beispiel (beide Seiten): Ohne Möglichkeit des elektronischen Rechtsverkehrs sind Zustelldienste möglich, sonst offen. -/
theorem zustelldienst_beispiele : zustelldienstMoeglich false = some true ∧ zustelldienstMoeglich true = none := by
  decide

/-- Beispiel (Grenzen beidseitig, Stichtag 1. 1. 2026): am Vortag nicht, am Stichtag ja, ohne Stichtag offen. -/
theorem verfuegbar_beispiele :
    ervVerfuegbar (some ⟨2026, 1, 1⟩) ⟨2025, 12, 31⟩ = some false ∧
    ervVerfuegbar (some ⟨2026, 1, 1⟩) ⟨2026, 1, 1⟩ = some true ∧ ervVerfuegbar none ⟨2026, 1, 1⟩ = none := by
  decide

/-- Beispiel (Mängel): Signatur und Beilagen einzeln und gemeinsam; ein anderes sicheres Verfahren ersetzt die Signatur;
ohne Anordnung kein Mangel. -/
theorem maengel_beispiele :
    maengel evv2015 ⟨true, false, true⟩ = [] ∧ maengel evv2015 ⟨false, false, true⟩ = [Mangel.signatur] ∧
    maengel evv2015 ⟨false, true, true⟩ = [] ∧ maengel evv2015 ⟨true, false, false⟩ = [Mangel.beilagen] ∧
    maengel evv2015 ⟨false, false, false⟩ = [Mangel.signatur, Mangel.beilagen] ∧
    maengel { evv2015 with signaturPflicht := false, beilagenElektronisch := false } ⟨false, false, false⟩ = [] := by
  decide

/-- Beispiel: Die Amtssignatur wird nur verlangt, soweit die Verordnung sie vorsieht. -/
theorem amtssignatur_beispiele :
    ausfertigungMangelfrei evv2015 false = false ∧ ausfertigungMangelfrei evv2015 true = true ∧
    ausfertigungMangelfrei { evv2015 with amtssignatur := false } false = true := by
  decide

/-- Beispiel (Teilnahmepflicht): Für die drei Berufsgruppen entscheidet die technische Möglichkeit, für andere ist es offen. -/
theorem teilnahmepflicht_beispiele :
    teilnahmepflicht .ja .rechtsanwalt = .ja ∧ teilnahmepflicht .nein .steuerberater = .nein ∧
    teilnahmepflicht .offen .wirtschaftspruefer = .offen ∧ teilnahmepflicht .ja .andere = .offen := by
  decide

/-- Beispiel (Formmangel): Nutzung heilt, Nichtnutzung folgt der Pflicht. -/
theorem formmangel_beispiele :
    formmangel .ja true = .nein ∧ formmangel .ja false = .ja ∧ formmangel .nein false = .nein ∧
    formmangel .offen false = .offen := by
  decide

/-- Feststehend schlägt offen: Wer den elektronischen Rechtsverkehr nutzt, hat keinen Formmangel, gleichgültig, ob die
Pflicht feststeht. -/
theorem formmangel_feststehend_schlaegt_offen (p : Wertung) : formmangel p true = .nein := rfl

/-- Monotonie (AGENTS.md 3.2): Wird die Wertung entschieden, bleibt ein entschiedener Formmangel gleich. -/
theorem formmangel_monoton (n : Bool) : Monoton (formmangel · n) := by
  intro a a' h
  have h' : a = Wertung.offen ∨ a = a' := h
  show formmangel a n = Wertung.offen ∨ formmangel a n = formmangel a' n
  rcases h' with h' | h'
  · subst h'
    cases n <;> simp [formmangel]
  · subst h'
    exact Or.inr rfl

/-- Beispiel (Einstellung): nur bei Formmangel und ungenutzter Frist; offen, wenn der Formmangel offen ist. -/
theorem einstellung_beispiele :
    einstellung .ja true = .ja ∧ einstellung .ja false = .nein ∧ einstellung .nein true = .nein ∧
    einstellung .offen true = .offen ∧ einstellung .offen false = .nein := by
  decide

/-- Beispiel (Einbringung): ohne Einlangen nichts; mit Übermittlungsstelle die Rückmeldung, ohne sie das Einlangen; ohne
Übermittlungsstelle das Einlangen. -/
theorem einbringung_beispiele :
    eingebrachtAm evv2015 false ⟨2026, 3, 2⟩ none = none ∧
    eingebrachtAm evv2015 true ⟨2026, 3, 2⟩ (some ⟨2026, 3, 1⟩) = some ⟨2026, 3, 1⟩ ∧
    eingebrachtAm evv2015 true ⟨2026, 3, 2⟩ none = some ⟨2026, 3, 2⟩ ∧
    eingebrachtAm { evv2015 with uebermittlungsstelle := false } true ⟨2026, 3, 2⟩ (some ⟨2026, 3, 1⟩) =
      some ⟨2026, 3, 2⟩ := by
  decide

/-- Beispiel (Fristwahrung, Grenzen beidseitig): am letzten Tag gewahrt, am Folgetag nicht, ohne Einbringung offen. -/
theorem frist_beispiele :
    fristGewahrt ⟨2026, 3, 10⟩ (some ⟨2026, 3, 10⟩) = some true ∧
    fristGewahrt ⟨2026, 3, 10⟩ (some ⟨2026, 3, 11⟩) = some false ∧ fristGewahrt ⟨2026, 3, 10⟩ none = none := by
  decide

/-- Beispiel (Zustellung): Freitag 6. 3. 2026 wird Montag 9. 3.; Sonntag 8. 3. wird ebenfalls Montag; Donnerstag wird Freitag;
bei Feiertag am Montag wird es Dienstag. -/
theorem zustellung_beispiele :
    let kein : Datum → Bool := fun _ => false
    let montagFrei : Datum → Bool := fun d => d == ⟨2026, 3, 9⟩
    zustellungstag kein ⟨2026, 3, 6⟩ = some ⟨2026, 3, 9⟩ ∧ zustellungstag kein ⟨2026, 3, 8⟩ = some ⟨2026, 3, 9⟩ ∧
    zustellungstag kein ⟨2026, 3, 5⟩ = some ⟨2026, 3, 6⟩ ∧ zustellungstag montagFrei ⟨2026, 3, 6⟩ = some ⟨2026, 3, 10⟩ := by
  decide +kernel

/-- Der Zustellungstag ist immer ein Werktag. -/
theorem naechsterWerktag_ist_werktag (feiertag : Datum → Bool) :
    ∀ (n : Nat) (d z : Datum), naechsterWerktag feiertag n d = some z → werktag feiertag z = true
  | 0, d, z, h => by simp [naechsterWerktag] at h
  | n + 1, d, z, h => by
    unfold naechsterWerktag at h
    cases hw : werktag feiertag d.folgetag
    · simp only [hw, Bool.false_eq_true, ↓reduceIte] at h
      exact naechsterWerktag_ist_werktag feiertag n _ z h
    · simp only [hw, ↓reduceIte, Option.some.injEq] at h
      subst h
      exact hw

/-- Der Zustellungstag ist ein Werktag, auch bei beliebigem Feiertagskalender. -/
theorem zustellung_ist_werktag (feiertag : Datum → Bool) (e z : Datum) (h : zustellungstag feiertag e = some z) :
    werktag feiertag z = true :=
  naechsterWerktag_ist_werktag feiertag 14 e z h

/-- Die Zählschranke (Beispiel beidseitig): Sind die dreizehn Tage nach Montag, 2. 3. 2026 frei, ist der vierzehnte Tag der
Zustellungstag; sind es vierzehn, gibt es kein Ergebnis; sind alle Tage frei, ebenfalls keines. -/
theorem zustellung_schranke :
    let frei13 : Datum → Bool := fun d => Datum.le ⟨2026, 3, 3⟩ d && Datum.le d ⟨2026, 3, 15⟩
    let frei14 : Datum → Bool := fun d => Datum.le ⟨2026, 3, 3⟩ d && Datum.le d ⟨2026, 3, 16⟩
    zustellungstag frei13 ⟨2026, 3, 2⟩ = some ⟨2026, 3, 16⟩ ∧ zustellungstag frei14 ⟨2026, 3, 2⟩ = none ∧
    zustellungstag (fun _ => true) ⟨2026, 3, 2⟩ = none := by
  decide +kernel

/-- Verbindung zu § 24a Z 3: Meldet die Übermittlungsstelle am 30. 6. 2025 die Übernahme zurück und langen die Daten am 1. 7. 2025
bei der Bundesrechenzentrum GmbH ein, ist die Eingabe am 30. 6. eingebracht und der Satz der Gebühr 240 Euro; ohne Rückmeldung
gilt das Einlangen am 1. 7. und der Satz ist 340 Euro. -/
theorem schuld_ueber_erv :
    (eingebrachtAm evv2015 true ⟨2025, 7, 1⟩ (some ⟨2025, 6, 30⟩)).map
      (fun e => AustrianLawLean.VwGG.Eingabengebuehr.satz (AustrianLawLean.VwGG.Eingabengebuehr.schuldTag true ⟨2025, 6, 29⟩ e)) =
        some 240 ∧
    (eingebrachtAm evv2015 true ⟨2025, 7, 1⟩ none).map
      (fun e => AustrianLawLean.VwGG.Eingabengebuehr.satz (AustrianLawLean.VwGG.Eingabengebuehr.schuldTag true ⟨2025, 6, 29⟩ e)) =
        some 340 := by
  decide

/-- Die Beschränkung des vierten Unterabschnitts: Nicht unmittelbar beim Gerichtshof einzubringende Schriftsätze sind
nicht erfasst. -/
theorem anwendbar_beispiele : anwendbar true = true ∧ anwendbar false = false := by decide

end AustrianLawLean.VwGG.ElektronischerRechtsverkehr
