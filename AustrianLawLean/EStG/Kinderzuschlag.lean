import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kinderzuschlag, Freibetrag für Amtsbescheinigungen und die Begriffe „Kind“ und „(Ehe)Partner“ (§§ 104, 105, 106 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 104 (`NOR40274904`), § 105 (`NOR40018905`), § 106 (`NOR40115101`). Die Fußnoten des § 104 nennen die Beträge der Verordnungen BGBl. II Nr. 285/2025 und Nr. 327/2026.

Ergänzt `EStG.Absetzbetraege` (Kinderabsetzbetrag, Alleinverdiener- und Alleinerzieherabsetzbetrag, Unterhaltsabsetzbetrag, § 33) um den **Kinderzuschlag** (§ 104, ab Juli 2025), der an den Kinderabsetzbetrag anknüpft, und um die
Begriffsbestimmungen des § 106, auf die das EStG und `EStG.Belastung` verweisen. § 105 gibt Inhabern von Amtsbescheinigungen und Opferausweisen einen Freibetrag; der Freibetrag nach § 105 ist in `EStG.Lohnsteuer` nicht modelliert (dort als Lücke genannt),
und ab 2027 tritt neben ihn der Aktivitätsfreibetrag nach § 105a (Verweis dort).

Zitate:
* **§ 104 EStG 1988:**
  * § 104 Abs 1 Satz 1: „Steuerpflichtigen steht jeweils für den Zeitraum von Juli bis Juni des Folgejahres (Anspruchszeitraum) ein Kinderzuschlag zu, wenn für den jeweiligen Monat der Kinderabsetzbetrag gewährt wird (§ 33 Abs. 3).“
  * § 104 Abs 1 Satz 2: „Ab Beginn des Kalendermonats, in dem das Kind das 18. Lebensjahr vollendet, steht kein Kinderzuschlag mehr zu.“
  * § 104 Abs 2 Satz 1: „Der Kinderzuschlag steht unter folgenden Voraussetzungen zu:“
  * § 104 Abs 2 Z 1: „Im rechtskräftigen Einkommensteuerbescheid für das dem Beginn des Anspruchszeitraumes vorangegangene Kalenderjahr wurde beim anspruchsberechtigten Steuerpflichtigen der Alleinerzieherabsetzbetrag oder bei ihm oder bei seinem (Ehe)Partner gemäß § 106 Abs. 3 der Alleinverdienerabsetzbetrag berücksichtigt.“
  * § 104 Abs 2 Z 2 Satz 1: „Der Anspruchsberechtigte oder dessen alleinverdienender (Ehe)Partner (Z 1) hat laut rechtskräftigem Einkommensteuerbescheid des dem Beginn des Anspruchszeitraumes vorangegangenen Kalenderjahres steuerpflichtige Einkünfte gemäß § 2 Abs. 3 Z 1 bis 4 erzielt und der im Bescheid ausgewiesene Gesamtbetrag der Einkünfte hat unter Einbeziehung der Bemessungsgrundlage für die Steuer, die auf sonstige Bezüge entfällt (§ 41 Abs. 4), den Betrag von 25 725 Euro … nicht überschritten.“
  * § 104 Abs 2 Z 2 Satz 2: „Auf Grund zwischenstaatlicher oder anderer völkerrechtlicher Vereinbarungen steuerfreie Einkünfte sind für Zwecke der Berechnung der Einkünfte wie steuerpflichtige Einkünfte zu behandeln.“
  * § 104 Abs 2 Z 3: „Leitet sich der Anspruch auf den Kinderzuschlag aus der Berücksichtigung des Alleinverdienerabsetzbetrages ab, steht er nur der alleinverdienenden Person oder dem (Ehe)Partner gemäß § 106 Abs. 3 zu, der für die Beurteilung des Anspruches auf den Alleinverdienerabsetzbetrag maßgebend war.“
  * § 104 Abs 3 Satz 1: „Der Kinderzuschlag beträgt für jedes Kind 60 Euro … im Kalendermonat und ist erstmals ab Juli 2025 im Wege der gemeinsamen Auszahlung mit dem Kinderabsetzbetrag zu berücksichtigen.“
  * § 104 Abs 3 Satz 2: „Liegt zum 1. Juli noch kein rechtskräftiger Einkommensteuerbescheid für das Vorjahr vor, ist ab Rechtskraft eines solchen der Kinderzuschlag für bisher unberücksichtigte Monate des Anspruchszeitraumes nachträglich auszuzahlen.“
  * § 104 Abs 4 Satz 1: „Der Kinderzuschlag gemäß Abs. 3 und der Grenzbetrag gemäß Abs. 2 Z 2 sind jährlich mit dem jeweils maßgeblichen Anpassungsfaktor des § 108f ASVG zu vervielfachen und zwar erstmals der Kinderzuschlag ab Jänner 2026 sowie der Grenzbetrag betreffend Einkommensteuerbescheide des Kalenderjahres 2025. Der Vervielfachung ist der im vorangegangenen Kalenderjahr geltende Betrag zugrunde zu legen.“
  * § 104 Abs 4 Satz 2: „Der vervielfachte Betrag ist kaufmännisch auf eine Dezimalstelle zu runden.“
  * § 104 Abs 4 Satz 3: „Der Bundesminister für Finanzen hat den für das folgende Kalenderjahr geltenden Betrag bis spätestens 15. November jeden Jahres zu ermitteln und mit Verordnung kundzumachen.“
  * § 104 Abs 5 Satz 1: „Wurde ein Kinderzuschlag zu Unrecht bezogen, ist § 26 des Familienlastenausgleichsgesetzes 1967 anzuwenden.“
  * § 104 Abs 5 Satz 2: „(____________________ Anm. 1: gemäß BGBl. II Nr. 285/2025 für Einkommensteuerbescheide 2025: 26 419,6 Euro gemäß BGBl. II Nr. 327/2026 für Einkommensteuerbescheide 2026: 27 317,9 Euro Anm. 2: gemäß BGBl. II Nr. 285/2025 für 2026: 61,6 Euro gemäß BGBl. II Nr. 327/2026 für 2027: 63,7 Euro)“
* **§ 105 EStG 1988:**
  * § 105: „Den Inhabern von Amtsbescheinigungen und Opferausweisen ist ein besonderer Freibetrag von 801 Euro jährlich bei Berechnung der Einkommensteuer (Lohnsteuer) abzuziehen.“
* **§ 106 EStG 1988:**
  * § 106 Abs 1: „Als Kinder im Sinne dieses Bundesgesetzes gelten Kinder, für die dem Steuerpflichtigen oder seinem (Ehe)Partner (Abs. 3) mehr als sechs Monate im Kalenderjahr ein Kinderabsetzbetrag nach § 33 Abs. 3 zusteht.“
  * § 106 Abs 2: „Als Kinder im Sinne dieses Bundesgesetzes gelten auch Kinder, für die dem Steuerpflichtigen mehr als sechs Monate im Kalenderjahr ein Unterhaltsabsetzbetrag nach § 33 Abs. 4 Z 3 zusteht.“
  * § 106 Abs 3 Satz 1: „(Ehe-)Partner ist eine Person, mit der der Steuerpflichtige verheiratet ist oder mit mindestens einem Kind (Abs. 1) in einer Lebensgemeinschaft lebt.“
  * § 106 Abs 3 Satz 2: „Einem (Ehe-)Partner ist gleichzuhalten, wer in einer Partnerschaft im Sinn des Eingetragene Partnerschaft-Gesetzes – EPG eingetragen ist.“
  * § 106 Abs 4: „Für Steuerpflichtige im Sinne des § 1 Abs. 4 sind die Abs. 1 bis 3 sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 104, § 105 und § 106 je 0 Treffer (0 Treffer heißt nur: unter dieser Zitierung ist im RIS (Justiz) nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (keine Rechtsprechung gelesen).

**Wortlautfragen:**
* § 106 Abs 1: „Kinder, für die dem Steuerpflichtigen oder seinem (Ehe)Partner (Abs. 3) mehr als sechs Monate im Kalenderjahr ein Kinderabsetzbetrag nach § 33 Abs. 3 zusteht.“ Ob die Monate beider Partner zusammengezählt werden, wenn jeder für sich höchstens sechs Monate hat, sagt der
  Text nicht. Das Modell gibt dann `offen` (`istKind`); steht einem von beiden allein mehr als sechs Monate zu, ist es `ja`, und reichen auch beide Zeiträume zusammen nicht, `nein`.
* § 104 Abs 1 Satz 2: „Ab Beginn des Kalendermonats, in dem das Kind das 18. Lebensjahr vollendet, steht kein Kinderzuschlag mehr zu.“ Das Modell rechnet nach Kalendermonaten (der Monat des 18. Geburtstags ist der erste Monat ohne Anspruch).
* § 104 Abs 2 Z 2: Der Grenzbetrag bezieht sich auf „Einkommensteuerbescheide“ des Kalenderjahres vor dem Anspruchszeitraum; der Text zu Abs 4 spricht vom „Kalenderjahr 2025“ als erstem valorisiertem Bescheidjahr. Das Modell ordnet die Beträge den Bescheidjahren 2024
  (25 725 Euro, Ausgangswert), 2025 und 2026 (Fußnote 1) zu.
* § 105 sagt nicht, von welcher Größe der Freibetrag abzuziehen ist („bei Berechnung der Einkommensteuer (Lohnsteuer)“); das Modell gibt den Betrag, nicht die Bezugsgröße.

## Befunde

* **Der Kinderzuschlag beträgt 60 Euro (2025), 61,60 Euro (2026) und 63,70 Euro (2027), der Grenzbetrag 25 725, 26 419,60 und 27 317,90 Euro (`kinderzuschlag_betraege`).** Die Faktoren 1,027 und 1,034 sind nicht aus § 108f ASVG gelesen, sondern aus den Fußnoten zurückgerechnet (Annahme). Der Satz `valorisierung_nach_fussnoten` ist deshalb nur ein Konsistenztest und kein Beleg: Mit diesen Faktoren und der Rundung auf eine Dezimalstelle (Abs 4 Satz 1 und 2) stimmt die Rechnung mit den Fußnotenwerten überein;
  das hätte mit jedem Faktor in der passenden Spanne gleichfalls gegolten.
* **Ohne Kinderabsetzbetrag, nach dem 18. Geburtstag, über dem Grenzbetrag oder ohne Z 1 gibt es keinen Kinderzuschlag (`kinderzuschlag_voraussetzungen`).**
* **Ein Anspruch aus dem Alleinverdienerabsetzbetrag steht nur der maßgebenden Person zu (`z3_nur_massgebende_person`).**
* **Das Bescheidjahr eines Monats ist das Jahr vor dem Beginn des Anspruchszeitraums (`bescheidjahr_beispiele`):** Für Juli 2026 bis Juni 2027 zählt der Bescheid 2025.

**Annahmen:**
* Beträge in Cent, Grenzbeträge ebenso. Der Anpassungsfaktor wird als Bruch aus Zähler und Nenner übergeben. Der Kinderzuschlag ist ab Juli 2025 modelliert; vor Juli 2025 gibt das Modell keinen Wert (`betragOffen`). Für Monate nach Dezember 2027 und Bescheidjahre nach 2026 ebenso.
* Dass einem Steuerpflichtigen für den Monat der Kinderabsetzbetrag „gewährt wird“, ist Eingabe (`Fall.kinderabsetzbetragGewaehrt`; das Modul `EStG.Absetzbetraege` berechnet den Kinderabsetzbetrag).

## Mutationstest

`tools/mutiere.py`, Stand 15. Dezember 2026 (nach der Korrekturrunde): 158 Mutanten, 149 gültig, 147 getötet, 2 überlebt (9 ungültig). Sätze ohne brechenden Mutanten und Definitionen ohne Killer: keine. Überlebende: (1) `kinderzuschlagBetrag` mit der Schwelle 2024 statt 2025 im `||`: Das Jahr 2024 fällt dann in den letzten Zweig `none`, das Ergebnis ist gleich (äquivalent). (2) Vertauschte Argumente in `z1Erfuellt` (`||`, kommutativ; äquivalent).

## Nicht modelliert

* @nicht-modelliert p104/abs5/satz1: Verweis auf § 26 FLAG (Rückforderung zu Unrecht bezogener Beträge); das FLAG ist nicht Teil dieses Pakets
* @nicht-modelliert p106/abs4: Verweis: Abs 1 bis 3 sind für Steuerpflichtige im Sinne des § 1 Abs 4 sinngemäß anzuwenden; § 1 Abs 4 gehört nicht zu diesem Paket

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 104 bis 106 EStG 1988 | `achtzehn_grenzmonat`, `valorisiere_rundung`, `valorisierung_nach_fussnoten`

namespace AustrianLawLean.EStG.Kinderzuschlag

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## § 104 Abs 1: Anspruchszeitraum und Alter -/

/-- Monatsnummer eines Kalendermonats: Jahr mal 12 plus Monat minus 1 (zum Vergleichen von Monaten). -/
def monatsnummer (jahr monat : Nat) : Nat := jahr * 12 + (monat - 1)

/-- § 104 Abs 1 Satz 1 und Abs 2 Z 1: Der Kinderzuschlag steht jeweils für den Zeitraum von Juli bis Juni des Folgejahres zu; maßgebend ist der Einkommensteuerbescheid für das dem Beginn des Anspruchszeitraumes vorangegangene Kalenderjahr.
    Das Ergebnis ist das Bescheidjahr für den Monat (`jahr`, `monat`): Juli bis Dezember: das Vorjahr; Jänner bis Juni: das Jahr davor.
    @key p104/abs1/satz1 -/
def bescheidjahr (jahr monat : Nat) : Nat := if 7 ≤ monat then jahr - 1 else jahr - 2

/-- **Satz (Bescheidjahr):** Für Juli 2026 bis Dezember 2026 und Jänner 2027 bis Juni 2027 zählt der Bescheid 2025; für Juli 2027 der Bescheid 2026; für Juni 2026 der Bescheid 2024. -/
theorem bescheidjahr_beispiele :
    bescheidjahr 2026 7 = 2025 ∧ bescheidjahr 2026 12 = 2025 ∧ bescheidjahr 2027 1 = 2025 ∧ bescheidjahr 2027 6 = 2025 ∧
    bescheidjahr 2027 7 = 2026 ∧ bescheidjahr 2026 6 = 2024 := by decide

/-- § 104 Abs 1 Satz 2: Ab Beginn des Kalendermonats, in dem das Kind das 18. Lebensjahr vollendet, steht kein Kinderzuschlag mehr zu. Im Monat (`jahr`, `monat`) steht er zu, wenn dieser Monat vor dem Monat des 18. Geburtstags liegt. Ob das Lebensjahr am Geburtstag selbst oder erst mit Ablauf des Vortags vollendet ist,
    sagt der Text nicht: Bei einem Geburtstag am Monatsersten ist daher der Vormonat `offen` (die Lesart, dass das Lebensjahr mit Ablauf des Vortags vollendet ist, machte ihn zum ersten Monat ohne Anspruch). Ab dem Monat des Geburtstags: `nein`.
    @key p104/abs1/satz2 -/
def vorAchtzehntemGeburtstagsmonat (geburt : Datum) (jahr monat : Nat) : Wertung :=
  let m18 := monatsnummer (geburt.jahr + 18) geburt.monat
  let m := monatsnummer jahr monat
  if m + 1 < m18 then .ja
  else if m + 1 = m18 then (if geburt.tag = 1 then .offen else .ja)
  else .nein

/-- **Satz (Grenzmonat 18. Geburtstag):** Geboren am 20. März 2010: bis Februar 2028 vor dem Monat des 18. Geburtstags, ab März 2028 nicht mehr; bei einem Geburtstag am Monatsersten ist der Vormonat offen (Lesart zur Vollendung des Lebensjahres), der Geburtsmonat selbst nicht mehr. -/
theorem achtzehn_grenzmonat :
    vorAchtzehntemGeburtstagsmonat ⟨2010, 3, 20⟩ 2028 2 = .ja ∧ vorAchtzehntemGeburtstagsmonat ⟨2010, 3, 20⟩ 2028 3 = .nein ∧
    vorAchtzehntemGeburtstagsmonat ⟨2010, 3, 1⟩ 2028 3 = .nein ∧ vorAchtzehntemGeburtstagsmonat ⟨2010, 3, 1⟩ 2028 2 = .offen ∧
    vorAchtzehntemGeburtstagsmonat ⟨2010, 3, 1⟩ 2028 1 = .ja ∧ vorAchtzehntemGeburtstagsmonat ⟨2010, 12, 31⟩ 2028 12 = .nein ∧
    vorAchtzehntemGeburtstagsmonat ⟨2010, 12, 31⟩ 2028 11 = .ja := by decide

/-! ## § 104 Abs 2: Voraussetzungen -/

/-- § 104 Abs 2 Z 1: Im rechtskräftigen Einkommensteuerbescheid des Vorjahres wurde beim Anspruchsberechtigten der Alleinerzieherabsetzbetrag oder bei ihm oder seinem (Ehe)Partner der Alleinverdienerabsetzbetrag berücksichtigt.
    @key p104/abs2/satz1
    @key p104/abs2/z1 -/
def z1Erfuellt (alleinerzieherabsetzbetragBeiAnspruchsberechtigtem alleinverdienerabsetzbetragBeiIhmOderPartner : Bool) : Bool :=
  alleinerzieherabsetzbetragBeiAnspruchsberechtigtem || alleinverdienerabsetzbetragBeiIhmOderPartner

/-- § 104 Abs 2 Z 2 Satz 1 und Abs 4 Satz 1, Fußnote 1: der Grenzbetrag für den Gesamtbetrag der Einkünfte im Einkommensteuerbescheid des Bescheidjahres, in Cent: 25 725 Euro (Ausgangswert), 26 419,60 Euro für Bescheide 2025, 27 317,90 Euro für Bescheide 2026.
    Andere Bescheidjahre: `none`.
    @key p104/abs2/z2/satz1
    @key p104/abs5/satz2 -/
def grenzbetrag : Nat → Option Nat
  | 2024 => some 2572500
  | 2025 => some 2641960
  | 2026 => some 2731790
  | _ => none

/-- § 104 Abs 2 Z 2 Satz 1 und 2: Der im Bescheid ausgewiesene Gesamtbetrag der Einkünfte hat unter Einbeziehung der Bemessungsgrundlage für die Steuer auf sonstige Bezüge (§ 41 Abs 4) den Grenzbetrag nicht überschritten; auf Grund zwischenstaatlicher oder anderer völkerrechtlicher
    Vereinbarungen steuerfreie Einkünfte zählen wie steuerpflichtige. Das Ergebnis ist die Summe, die mit dem Grenzbetrag zu vergleichen ist.
    @key p104/abs2/z2/satz2 -/
def einkuenfteFuerGrenzbetrag (gesamtbetragEinkuenfte sonstigeBezuegeBemessung voelkerrechtlichSteuerfrei : Nat) : Nat :=
  gesamtbetragEinkuenfte + sonstigeBezuegeBemessung + voelkerrechtlichSteuerfrei

/-- Ob die Summe den Grenzbetrag des Bescheidjahres „nicht überschritten“ hat (genau der Grenzbetrag genügt); `none`, wenn für das Bescheidjahr kein Grenzbetrag modelliert ist. -/
def grenzbetragEingehalten (bescheidjahr summe : Nat) : Option Bool := (grenzbetrag bescheidjahr).map (fun g => decide (summe ≤ g))

/-- § 104 Abs 2 Z 3: Leitet sich der Anspruch aus dem Alleinverdienerabsetzbetrag ab, steht der Kinderzuschlag nur der alleinverdienenden Person oder dem (Ehe)Partner zu, der für den Anspruch auf den Alleinverdienerabsetzbetrag maßgebend war.
    Das Ergebnis sagt, ob Z 3 dem Anspruch nicht entgegensteht (bei einem Anspruch aus dem Alleinerzieherabsetzbetrag ist Z 3 ohne Wirkung).
    @key p104/abs2/z3 -/
def z3Erfuellt (leitetSichAusAlleinverdienerabsetzbetragAb istMassgebendePerson : Bool) : Bool :=
  !leitetSichAusAlleinverdienerabsetzbetragAb || istMassgebendePerson

/-- **Satz (Z 3):** Aus dem Alleinverdienerabsetzbetrag nur für die maßgebende Person; sonst unbeschränkt. -/
theorem z3_nur_massgebende_person :
    z3Erfuellt true true = true ∧ z3Erfuellt true false = false ∧ z3Erfuellt false false = true ∧ z3Erfuellt false true = true := by decide

/-! ## § 104 Abs 3: Höhe -/

/-- § 104 Abs 3 Satz 1, Abs 4 und Fußnote 2: der Kinderzuschlag je Kind und Kalendermonat in Cent: 60 Euro ab Juli 2025 (erstmals), 61,60 Euro 2026, 63,70 Euro 2027; vor Juli 2025 und nach 2027: `none`.
    @key p104/abs3/satz1 -/
def kinderzuschlagBetrag (jahr monat : Nat) : Option Nat :=
  if jahr < 2025 || (jahr = 2025 && monat < 7) then none
  else if jahr = 2025 then some 6000
  else if jahr = 2026 then some 6160
  else if jahr = 2027 then some 6370
  else none

/-- § 104 Abs 4 Satz 1 und 2: Der Betrag des Vorjahres wird mit dem Anpassungsfaktor (Bruch `zaehler / nenner`) vervielfacht und kaufmännisch auf eine Dezimalstelle (Euro, also 10 Cent) gerundet. Halbe Zehntel runden auf.
    @key p104/abs4/satz1
    @key p104/abs4/satz2 -/
def valorisiere (betragCent zaehler nenner : Nat) : Nat := (2 * betragCent * zaehler + 10 * nenner) / (20 * nenner) * 10

/-- **Satz (Rundung auf zehn Cent, kaufmännisch):** 60 Euro mal 1,027 sind 61,62 Euro, gerundet 61,60 Euro; die Grenzzahlen: 61,65 Euro runden auf 61,70 Euro, 61,64 Euro auf 61,60 Euro. -/
theorem valorisiere_rundung :
    valorisiere 6000 1027 1000 = 6160 ∧ valorisiere 6165 1 1 = 6170 ∧ valorisiere 6164 1 1 = 6160 ∧ valorisiere 6160 1 1 = 6160 := by decide

/-- **Satz (Konsistenz mit den Fußnoten, nicht deren Beleg):** Mit den Faktoren 1,027 (2026) und 1,034 (2027), aus den Fußnoten zurückgerechnet (die Faktoren selbst stehen nicht im gelesenen Text), stimmt das Ergebnis der Rechenregel mit dem Betrag der Fußnote überein: Kinderzuschlag 60 Euro, 61,60 Euro,
    63,70 Euro; Grenzbetrag 25 725 Euro, 26 419,60 Euro, 27 317,90 Euro. -/
theorem valorisierung_nach_fussnoten :
    valorisiere 6000 1027 1000 = 6160 ∧ valorisiere 6160 1034 1000 = 6370 ∧
    valorisiere 2572500 1027 1000 = 2641960 ∧ valorisiere 2641960 1034 1000 = 2731790 := by decide

/-- **Satz (Beträge je Monat und Grenzbeträge je Bescheidjahr):** Vor Juli 2025 kein Wert, ab Juli 2025 60 Euro, 2026 61,60 Euro, 2027 63,70 Euro, danach kein Wert; Grenzbeträge für 2024, 2025 und 2026, sonst keiner. -/
theorem kinderzuschlag_betraege :
    kinderzuschlagBetrag 2025 6 = none ∧ kinderzuschlagBetrag 2025 7 = some 6000 ∧ kinderzuschlagBetrag 2025 12 = some 6000 ∧
    kinderzuschlagBetrag 2026 1 = some 6160 ∧ kinderzuschlagBetrag 2027 12 = some 6370 ∧ kinderzuschlagBetrag 2028 1 = none ∧
    kinderzuschlagBetrag 2024 12 = none ∧ grenzbetrag 2024 = some 2572500 ∧ grenzbetrag 2025 = some 2641960 ∧
    grenzbetrag 2026 = some 2731790 ∧ grenzbetrag 2023 = none ∧ grenzbetrag 2027 = none := by decide

/-- § 104 Abs 3 Satz 2: Liegt zum 1. Juli noch kein rechtskräftiger Einkommensteuerbescheid für das Vorjahr vor, ist ab Rechtskraft eines solchen der Kinderzuschlag für bisher unberücksichtigte Monate des Anspruchszeitraumes (höchstens zwölf) nachträglich auszuzahlen.
    @key p104/abs3/satz2 -/
def nachzahlung (monatsbetrag unberuecksichtigteMonate : Nat) : Nat := monatsbetrag * min unberuecksichtigteMonate 12

/-- § 104 Abs 4 Satz 3: Der Bundesminister für Finanzen hat den für das folgende Kalenderjahr geltenden Betrag bis spätestens 15. November jeden Jahres zu ermitteln und kundzumachen; der letzte Tag ist der 15. November.
    @key p104/abs4/satz3 -/
def kundmachungSpaetestens (jahr : Nat) : Datum := ⟨jahr, 11, 15⟩

/-- **Satz (Nachzahlung und Kundmachung):** Fünf unberücksichtigte Monate zu 61,60 Euro: 308 Euro; mehr als zwölf Monate gibt es nicht; die Kundmachung für 2027 spätestens am 15. November 2026. -/
theorem nachzahlung_beispiele :
    nachzahlung 6160 5 = 30800 ∧ nachzahlung 6160 12 = 73920 ∧ nachzahlung 6160 13 = 73920 ∧ nachzahlung 6160 0 = 0 ∧
    kundmachungSpaetestens 2026 = ⟨2026, 11, 15⟩ := by decide

/-! ## Der Anspruch eines Monats -/

/-- Ein Anspruchsmonat. -/
structure Fall where
  /-- Kalenderjahr des Monats. -/
  jahr : Nat
  /-- Kalendermonat 1 bis 12. -/
  monat : Nat
  /-- Geburtsdatum des Kindes. -/
  geburt : Datum
  /-- Für den Monat wird der Kinderabsetzbetrag gewährt (Abs 1 Satz 1). -/
  kinderabsetzbetragGewaehrt : Bool
  /-- Z 2 Satz 1: Der Anspruchsberechtigte oder sein alleinverdienender (Ehe)Partner hat laut rechtskräftigem Bescheid des Vorjahres steuerpflichtige Einkünfte nach § 2 Abs 3 Z 1 bis 4 erzielt. -/
  einkuenfteNachParagraph2Abs3Z1Bis4 : Bool
  /-- Z 1: Alleinerzieherabsetzbetrag beim Anspruchsberechtigten berücksichtigt. -/
  alleinerzieherabsetzbetrag : Bool
  /-- Z 1: Alleinverdienerabsetzbetrag bei ihm oder dem (Ehe)Partner berücksichtigt. -/
  alleinverdienerabsetzbetrag : Bool
  /-- Z 2: im Bescheid ausgewiesener Gesamtbetrag der Einkünfte, in Cent. -/
  gesamtbetragEinkuenfte : Nat
  /-- Z 2: Bemessungsgrundlage für die Steuer auf sonstige Bezüge (§ 41 Abs 4), in Cent. -/
  sonstigeBezuegeBemessung : Nat
  /-- Z 2 Satz 2: völkerrechtlich steuerfreie Einkünfte, in Cent. -/
  voelkerrechtlichSteuerfrei : Nat
  /-- Z 3: Der Anspruch leitet sich aus dem Alleinverdienerabsetzbetrag ab. -/
  leitetSichAusAlleinverdienerabsetzbetragAb : Bool
  /-- Z 3: Die Person war für den Alleinverdienerabsetzbetrag maßgebend. -/
  massgebendePerson : Bool

/-- Der Ausgang für einen Monat. -/
inductive Anspruch where
  /-- Der Kinderzuschlag steht zu (Betrag in Cent). -/
  | zu (cent : Nat)
  /-- Mindestens eine Voraussetzung ist nach den Eingaben nicht erfüllt. -/
  | stehtNichtZu
  /-- Ob der Anspruch besteht, hängt von einer im Text nicht entschiedenen Lesart ab (18. Geburtstag am Monatsersten). -/
  | lesartOffen
  /-- Für den Monat ist der Betrag oder der Grenzbetrag im Modell nicht angegeben. -/
  | betragOffen
  deriving DecidableEq, Repr

/-- § 104 Abs 1 bis 3: Der Kinderzuschlag eines Monats. Er steht zu, wenn der Kinderabsetzbetrag gewährt wird (Abs 1 Satz 1), das Kind den Monat des 18. Geburtstags noch nicht erreicht hat (Satz 2), Z 1, Z 2 (einschließlich der Einkünfte nach § 2 Abs 3 Z 1 bis 4 und des Grenzbetrags) und Z 3 erfüllt sind. Fehlt der Betrag oder der Grenzbetrag, ist das Ergebnis `betragOffen`; hängt es nur vom 18. Geburtstag am Monatsersten ab, `lesartOffen`.
    @key p104/abs2/z2/satz1
    @key p104/abs2/satz1 -/
def kinderzuschlag (f : Fall) : Anspruch :=
  match kinderzuschlagBetrag f.jahr f.monat,
    grenzbetragEingehalten (bescheidjahr f.jahr f.monat) (einkuenfteFuerGrenzbetrag f.gesamtbetragEinkuenfte f.sonstigeBezuegeBemessung f.voelkerrechtlichSteuerfrei) with
  | some betrag, some eingehalten =>
    match Wertung.und
        (Wertung.ofBool (f.kinderabsetzbetragGewaehrt && f.einkuenfteNachParagraph2Abs3Z1Bis4 &&
          z1Erfuellt f.alleinerzieherabsetzbetrag f.alleinverdienerabsetzbetrag && eingehalten &&
          z3Erfuellt f.leitetSichAusAlleinverdienerabsetzbetragAb f.massgebendePerson))
        (vorAchtzehntemGeburtstagsmonat f.geburt f.jahr f.monat) with
    | .ja => .zu betrag
    | .nein => .stehtNichtZu
    | .offen => .lesartOffen
  | _, _ => .betragOffen

/-- Beispiel: Alleinerzieherin, ein Kind geboren 2015, Monat Oktober 2026; Gesamtbetrag der Einkünfte 24 000 Euro, sonstige Bezüge 2 000 Euro (Summe 26 000 Euro, unter 26 419,60 Euro für den Bescheid 2025). -/
def beispiel : Fall :=
  { jahr := 2026, monat := 10, geburt := ⟨2015, 5, 3⟩, kinderabsetzbetragGewaehrt := true, einkuenfteNachParagraph2Abs3Z1Bis4 := true, alleinerzieherabsetzbetrag := true,
    alleinverdienerabsetzbetrag := false, gesamtbetragEinkuenfte := 2400000, sonstigeBezuegeBemessung := 200000, voelkerrechtlichSteuerfrei := 0,
    leitetSichAusAlleinverdienerabsetzbetragAb := false, massgebendePerson := false }

/-- **Satz (jede Voraussetzung nötig):** Im Beispiel steht der Kinderzuschlag zu (61,60 Euro); ohne gewährten Kinderabsetzbetrag, ohne Z 1, mit Alter ab dem 18. Geburtsmonat, über dem Grenzbetrag oder mit nicht maßgebender Person (Z 3) nicht;
    am Grenzbetrag selbst (26 419,60 Euro) noch, einen Cent darüber nicht mehr; Monate ohne Betrag sind `betragOffen`. -/
theorem kinderzuschlag_voraussetzungen :
    kinderzuschlag beispiel = .zu 6160 ∧
    kinderzuschlag { beispiel with kinderabsetzbetragGewaehrt := false } = .stehtNichtZu ∧
    kinderzuschlag { beispiel with alleinerzieherabsetzbetrag := false } = .stehtNichtZu ∧
    kinderzuschlag { beispiel with alleinerzieherabsetzbetrag := false, alleinverdienerabsetzbetrag := true } = .zu 6160 ∧
    kinderzuschlag { beispiel with geburt := ⟨2008, 10, 1⟩ } = .stehtNichtZu ∧
    kinderzuschlag { beispiel with geburt := ⟨2008, 11, 1⟩ } = .lesartOffen ∧
    kinderzuschlag { beispiel with geburt := ⟨2008, 11, 2⟩ } = .zu 6160 ∧
    kinderzuschlag { beispiel with einkuenfteNachParagraph2Abs3Z1Bis4 := false } = .stehtNichtZu ∧
    kinderzuschlag { beispiel with einkuenfteNachParagraph2Abs3Z1Bis4 := false, geburt := ⟨2008, 11, 1⟩ } = .stehtNichtZu ∧
    kinderzuschlag { beispiel with gesamtbetragEinkuenfte := 2441960 } = .zu 6160 ∧
    kinderzuschlag { beispiel with gesamtbetragEinkuenfte := 2441961 } = .stehtNichtZu ∧
    kinderzuschlag { beispiel with voelkerrechtlichSteuerfrei := 1 , gesamtbetragEinkuenfte := 2441960 } = .stehtNichtZu ∧
    kinderzuschlag { beispiel with sonstigeBezuegeBemessung := 241961 } = .stehtNichtZu ∧
    kinderzuschlag { beispiel with leitetSichAusAlleinverdienerabsetzbetragAb := true } = .stehtNichtZu ∧
    kinderzuschlag { beispiel with leitetSichAusAlleinverdienerabsetzbetragAb := true, massgebendePerson := true } = .zu 6160 ∧
    kinderzuschlag { beispiel with jahr := 2025, monat := 6 } = .betragOffen ∧
    kinderzuschlag { beispiel with jahr := 2028, monat := 1 } = .betragOffen := by decide +kernel

/-! ## § 105: Freibetrag für Inhaber von Amtsbescheinigungen und Opferausweisen -/

/-- § 105: Den Inhabern von Amtsbescheinigungen und Opferausweisen ist ein besonderer Freibetrag von 801 Euro jährlich bei Berechnung der Einkommensteuer (Lohnsteuer) abzuziehen. Das Ergebnis ist der Freibetrag in Cent; für Personen ohne Amtsbescheinigung und Opferausweis sagt § 105 nichts (`none`).
    @key p105/t1 -/
def freibetrag105 (inhaberAmtsbescheinigungOderOpferausweis : Bool) : Option Nat :=
  if inhaberAmtsbescheinigungOderOpferausweis then some 80100 else none

/-- **Satz (801 Euro):** Inhaber: 801 Euro; andere: der Text sagt nichts. -/
theorem freibetrag105_beispiele : freibetrag105 true = some 80100 ∧ freibetrag105 false = none := by decide

/-! ## § 106: Kinder und (Ehe)Partner -/

/-- § 106 Abs 1 und 2: Als Kinder gelten Kinder, für die dem Steuerpflichtigen oder seinem (Ehe)Partner mehr als sechs Monate im Kalenderjahr der Kinderabsetzbetrag (§ 33 Abs 3) zusteht (Abs 1), und Kinder, für die dem Steuerpflichtigen mehr als sechs Monate im Kalenderjahr der Unterhaltsabsetzbetrag
    (§ 33 Abs 4 Z 3) zusteht (Abs 2). Steht einem von beiden für sich mehr als sechs Monate der Kinderabsetzbetrag zu, ist es ein Kind (`ja`); reichen erst die Monate mehrerer Absetzbeträge (beider Partner oder Kinder- und Unterhaltsabsetzbetrag in verschiedenen Monaten) zusammen über sechs, lässt der Text offen, ob sie zählen (`offen`); sonst `nein`.
    @key p106/abs1
    @key p106/abs2 -/
def istKind (monateKinderabsetzbetragSteuerpflichtiger monateKinderabsetzbetragPartner monateUnterhaltsabsetzbetrag : Nat) : Wertung :=
  if 6 < monateKinderabsetzbetragSteuerpflichtiger || 6 < monateKinderabsetzbetragPartner || 6 < monateUnterhaltsabsetzbetrag then .ja
  else if 6 < monateKinderabsetzbetragSteuerpflichtiger + monateKinderabsetzbetragPartner + monateUnterhaltsabsetzbetrag then .offen
  else .nein

/-- **Satz (mehr als sechs Monate):** Genau sechs Monate genügen nicht, sieben genügen; vier und vier Monate: offen, ob zusammengezählt wird; der Unterhaltsabsetzbetrag zählt für sich, nicht mit dem Kinderabsetzbetrag des Partners zusammen. -/
theorem kind_mehr_als_sechs_monate :
    istKind 6 0 0 = .nein ∧ istKind 7 0 0 = .ja ∧ istKind 0 7 0 = .ja ∧ istKind 0 0 7 = .ja ∧ istKind 0 0 6 = .nein ∧
    istKind 4 4 0 = .offen ∧ istKind 3 3 0 = .nein ∧ istKind 4 3 0 = .offen ∧ istKind 3 3 3 = .offen ∧ istKind 3 0 4 = .offen ∧ istKind 0 3 4 = .offen ∧ istKind 2 2 2 = .nein ∧ istKind 0 0 0 = .nein := by decide

/-- § 106 Abs 3: (Ehe-)Partner ist eine Person, mit der der Steuerpflichtige verheiratet ist oder mit mindestens einem Kind (Abs 1) in einer Lebensgemeinschaft lebt (Satz 1); einem (Ehe-)Partner ist gleichzuhalten, wer in einer Partnerschaft im Sinn des Eingetragene Partnerschaft-Gesetzes eingetragen ist (Satz 2).
    @key p106/abs3/satz1
    @key p106/abs3/satz2 -/
def istPartner (verheiratet lebensgemeinschaftMitKind eingetragenePartnerschaft : Bool) : Bool :=
  verheiratet || lebensgemeinschaftMitKind || eingetragenePartnerschaft

/-- **Satz (drei Wege):** Ehe, Lebensgemeinschaft mit einem Kind und eingetragene Partnerschaft begründen jeweils die Partnereigenschaft; ohne alle drei nicht. -/
theorem partner_drei_wege :
    istPartner true false false = true ∧ istPartner false true false = true ∧ istPartner false false true = true ∧ istPartner false false false = false := by decide

/-- **Satz (Monatsnummer):** Jahr mal zwölf plus Monat minus eins. -/
theorem monatsnummer_werte :
    monatsnummer 2026 1 = 24312 ∧ monatsnummer 2026 3 = 24314 ∧ monatsnummer 2026 12 = 24323 ∧ monatsnummer 2027 1 = 24324 := by decide

/-- **Satz (Rundungsgrenze der Valorisierung):** 61,645 Euro runden auf 61,60 Euro ab; die Rundung ist erst ab 61,65 Euro nach oben. -/
theorem valorisiere_grenze :
    valorisiere 12329 1 2 = 6160 ∧ valorisiere 12331 1 2 = 6170 := by decide

/-- **Satz (Partner und Kinderabsetzbetrag):** Genau sechs Monate beim Partner genügen nicht. -/
theorem kind_partner_sechs : istKind 0 6 0 = .nein ∧ istKind 6 6 0 = .offen ∧ istKind 0 7 0 = .ja := by decide

end AustrianLawLean.EStG.Kinderzuschlag
