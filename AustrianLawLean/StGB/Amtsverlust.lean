import AustrianLawLean.StGB.Bausteine

/-!
# Strafgesetzbuch — Amtsverlust und andere Rechtsfolgen der Verurteilung (§ 27 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 27 (`NOR40023097`).

Ob eine Rechtsfolge bedingt nachgesehen ist (§ 44 Abs 2), ist hier eine Eingabe; die Voraussetzungen der Nachsicht stehen in
`StGB.BedingteNachsicht`.

Zitate:
* **§ 27 Abs 1 StGB:** „Mit der Verurteilung durch ein inländisches Gericht wegen einer oder mehrerer mit Vorsatz begangener strafbarer Handlungen zu einer Freiheitsstrafe ist bei einem Beamten der Verlust des Amtes verbunden, wenn“
* **§ 27 Abs 1 Z 1 bis 3 StGB:** „die verhängte Freiheitsstrafe ein Jahr übersteigt,“ — „die nicht bedingt nachgesehene Freiheitsstrafe sechs Monate übersteigt oder“ — „die Verurteilung auch oder ausschließlich wegen des Vergehens des Missbrauchs eines Autoritätsverhältnisses (§ 212 StGB) erfolgt ist.“
* **§ 27 Abs 2 StGB:** „Zieht eine strafgerichtliche Verurteilung nach einem Bundesgesetz eine andere als die im Abs. 1 genannte Rechtsfolge nach sich, so endet die Rechtsfolge, wenn nichts anderes bestimmt ist, soweit sie nicht im Verlust besonderer auf Wahl, Verleihung oder Ernennung beruhender Rechte besteht, nach fünf Jahren. Die Frist beginnt, sobald die Strafe vollstreckt ist und vorbeugende Maßnahmen vollzogen oder weggefallen sind; ist die Strafe nur durch Anrechnung einer Vorhaft verbüßt worden, so beginnt die Frist mit Rechtskraft des Urteils.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 27 (10 Treffer). Nicht abgefragt: VwGH und VfGH.
Eingeordnet:
* § 27, OGH **RS0090527** (`ECLI:AT:OGH0002:1983:RS0090527`, 11Os18/83, zuletzt 2003-06-05): »Die Rechtsfolge des Amtsverlusts tritt mit Rechtskraft der entsprechenden Verurteilung ex lege ein, ohne daß es einer Feststellungsentscheidung des Gerichts bedarf.« (`amtsverlust`: keine Ermessensentscheidung)
* § 27, OGH **RS0090525** (`ECLI:AT:OGH0002:1983:RS0090525`, 11Os18/83, zuletzt 1983-02-23): »Wird in einem die Voraussetzungen des § 27 Abs 1 StGB erfüllenden Urteil eine bedingte Nachsicht des Amtsverlusts nicht ausgesprochen, dann ist mit Urteilsrechtskraft das Dienstverhältnis des verurteilten Beamten aufgelöst.« (`amtsverlustTritt`)
* § 27, OGH **RS0090521** (`ECLI:AT:OGH0002:1991:RS0090521`, 16Os12/91, zuletzt 1991-04-05): »Bedienstete der Österreichischen Bundesbahnen stehen nicht in einem öffentlich-rechtlichen Dienstverhältnis und sind demgemäß nicht Beamte im Sinne des § 27 StGB.« (`Verurteilung.beamter` als Wertung)
* § 27, OGH **RS0090517** (`ECLI:AT:OGH0002:1995:RS0090517`, 15Os163/95, zuletzt 1995-12-14): »mit einer Verurteilung zu mehr als einem Jahr Freiheitsstrafe ex lege verbundene« (Z 1)
* § 27, OGH **RS0090512** (`ECLI:AT:OGH0002:1988:RS0090512`, 12Os108/88, zuletzt 1994-09-22) und **RS0119774** (`ECLI:AT:OGH0002:2005:RS0119774`, 15Os129/04, zuletzt 2026-04-21): bedingte Nachsicht der Rechtsfolge, eingeordnet und als Spannung in `StGB.BedingteNachsicht`.
* § 27, OGH **RS0119775** (`ECLI:AT:OGH0002:2005:RS0119775`, 15Os129/04, zuletzt 2005-02-17): »Die bedingte Nachsicht einer Rechtsfolge kann infolge einer planwidrigen materiellrechtlichen Gesetzeslücke (s § 495 Abs 1 StPO) nicht widerrufen werden.« (Widerruf nicht modelliert)
* Gelesen und gestrichen (anderer Tatbestand oder ohne Bezug zu § 27): RS0087902, RS0090186, RS0096736.

## Spannungen

Keine dokumentierte Abweichung zu § 27 selbst; zur bedingten Nachsicht des Amtsverlusts siehe `StGB.BedingteNachsicht`.

## Befunde

* **Grenzen (`amtsverlust_grenzen`):** Verhängt mehr als zwölf Monate, oder unbedingt mehr als sechs Monate, oder Verurteilung auch
  nach § 212; bei zwölf beziehungsweise sechs Monaten noch kein Amtsverlust.
* **Nur Vorsatz, nur inländisch (`fahrlaessig_kein_amtsverlust`):** Fahrlässige Taten und ausländische Urteile führen nicht zum
  Amtsverlust nach § 27.
* **Andere Rechtsfolgen enden nach fünf Jahren (`rechtsfolge_ende`):** außer das Gesetz bestimmt anderes oder es geht um besondere
  Rechte aus Wahl, Verleihung oder Ernennung.

**Annahmen:**
* Ob jemand Beamter ist (öffentlich-rechtliches Dienstverhältnis, RS0090521), ist eine Eingabe.
* Zeiten werden in ganzen Monaten gezählt.

## Nicht modelliert

* Der Widerruf einer bedingten Nachsicht der Rechtsfolge (RS0119775) und dienstrechtliche Folgen außerhalb des StGB.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 27 StGB (Amtsverlust, Ende anderer Rechtsfolgen nach fünf Jahren), OGH RS0090527, RS0090525, RS0090521 | `amtsverlust_grenzen`, `fahrlaessig_kein_amtsverlust`, `rechtsfolge_ende`

namespace AustrianLawLean.StGB.Amtsverlust

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Verurteilung, um die es geht. -/
structure Verurteilung where
  /-- Ist der Verurteilte Beamter (RS0090521)? -/
  beamter : Wertung := .offen
  /-- Durch ein inländisches Gericht? -/
  inlaendisch : Bool
  /-- Wegen einer oder mehrerer mit Vorsatz begangener strafbarer Handlungen? -/
  vorsaetzlich : Bool
  /-- Verhängte Freiheitsstrafe in Monaten (0: keine Freiheitsstrafe). -/
  freiheitsstrafeMonate : Nat
  /-- Davon nicht bedingt nachgesehen, in Monaten. -/
  unbedingtMonate : Nat
  /-- Auch oder ausschließlich wegen § 212 StGB? -/
  auch212 : Bool
  deriving DecidableEq, Repr

/-- § 27 Abs 1: Ist mit der Verurteilung der Verlust des Amtes verbunden (ex lege, RS0090527)?
    @key p27/abs1 -/
def amtsverlust (v : Verurteilung) : Wertung :=
  Wertung.und v.beamter
    (Wertung.ofBool (v.inlaendisch && v.vorsaetzlich && decide (0 < v.freiheitsstrafeMonate) &&
      (decide (12 < v.freiheitsstrafeMonate) || decide (6 < v.unbedingtMonate) || v.auch212)))

/-- Tritt der Amtsverlust ein, wenn er nicht nach § 44 Abs 2 bedingt nachgesehen ist (RS0090525)? -/
def amtsverlustTritt (v : Verurteilung) (bedingtNachgesehen : Wertung) : Wertung :=
  Wertung.und (amtsverlust v) (Wertung.nicht bedingtNachgesehen)

/-- Eine Musterverurteilung: Beamter, inländisch, vorsätzlich. -/
def muster (fs unbedingt : Nat) : Verurteilung :=
  { beamter := .ja, inlaendisch := true, vorsaetzlich := true, freiheitsstrafeMonate := fs, unbedingtMonate := unbedingt,
    auch212 := false }

/-- **Satz (§ 27 Abs 1 Z 1 bis 3):** Grenzen an beiden Seiten. -/
theorem amtsverlust_grenzen :
    amtsverlust (muster 12 0) = .nein ∧ amtsverlust (muster 13 0) = .ja ∧
    amtsverlust (muster 12 6) = .nein ∧ amtsverlust (muster 12 7) = .ja ∧
    amtsverlust { muster 1 0 with auch212 := true } = .ja ∧
    amtsverlust { muster 0 0 with auch212 := true } = .nein := by
  decide

/-- **Satz (§ 27 Abs 1):** Nur bei Vorsatztaten und inländischen Urteilen; ohne Angabe zur Beamteneigenschaft offen. -/
theorem fahrlaessig_kein_amtsverlust :
    amtsverlust { muster 24 24 with vorsaetzlich := false } = .nein ∧
    amtsverlust { muster 24 24 with inlaendisch := false } = .nein ∧
    amtsverlust { muster 24 24 with beamter := .offen } = .offen ∧
    amtsverlust { muster 24 24 with beamter := .nein } = .nein := by
  decide

/-- **Befund (RS0090525):** Ohne bedingte Nachsicht tritt der Amtsverlust ein, mit ihr nicht. -/
theorem nachsicht_hindert :
    amtsverlustTritt (muster 13 0) .nein = .ja ∧ amtsverlustTritt (muster 13 0) .ja = .nein := by
  decide

/-! ## Andere Rechtsfolgen (§ 27 Abs 2) -/

/-- § 27 Abs 2 Satz 2: Beginn der Frist in Monaten: sobald die Strafe vollstreckt ist und die Maßnahmen vollzogen oder
    weggefallen sind; bei Verbüßung nur durch Anrechnung einer Vorhaft mit Rechtskraft des Urteils.
    @key p27/abs2/satz2 -/
def fristbeginn (vollstrecktMonat massnahmenEndeMonat rechtskraftMonat : Nat) (nurVorhaft : Bool) : Nat :=
  if nurVorhaft then rechtskraftMonat else max vollstrecktMonat massnahmenEndeMonat

/-- § 27 Abs 2 Satz 1: Monat, in dem eine andere Rechtsfolge endet; `none`, wenn das Gesetz anderes bestimmt oder es um den
    Verlust besonderer auf Wahl, Verleihung oder Ernennung beruhender Rechte geht.
    @key p27/abs2/satz1 -/
def rechtsfolgeEndet (anderesBestimmt besondereRechte : Bool) (beginnMonat : Nat) : Option Nat :=
  if anderesBestimmt || besondereRechte then none else some (beginnMonat + 60)

/-- **Satz (§ 27 Abs 2):** Fünf Jahre ab dem späteren von Vollstreckung und Maßnahmenende; bei Vorhaft ab Rechtskraft. -/
theorem rechtsfolge_ende :
    rechtsfolgeEndet false false (fristbeginn 10 20 3 false) = some 80 ∧
    rechtsfolgeEndet false false (fristbeginn 10 20 3 true) = some 63 ∧
    rechtsfolgeEndet false true (fristbeginn 10 20 3 false) = none ∧
    rechtsfolgeEndet true false (fristbeginn 10 20 3 false) = none := by
  decide

end AustrianLawLean.StGB.Amtsverlust
