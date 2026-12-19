import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Kriminalpolizei: Exekutivdienst und Gemeindewachkörper (§ 18 StPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 18 (`NOR40153711`).

Das Modul rechnet, wer den kriminalpolizeilichen Exekutivdienst versieht (Abs 3), und die Unterstellung und Aufhebung der Unterstellung eines
Gemeindewachkörpers (Abs 4).

Zitate:
* **§ 18 StPO:**
  * § 18 Abs 1: „Kriminalpolizei besteht in der Wahrnehmung von Aufgaben im Dienste der Strafrechtspflege (Art. 10 Abs. 1 Z 6 B-VG).“
  * § 18 Abs 2: „Kriminalpolizei obliegt den Sicherheitsbehörden, deren Organisation und örtliche Zuständigkeit sich nach den Vorschriften des Sicherheitspolizeigesetzes über die Organisation der Sicherheitsverwaltung richten.“
  * § 18 Abs 3: „Die Organe des öffentlichen Sicherheitsdienstes (§ 5 Abs. 2 SPG) versehen den kriminalpolizeilichen Exekutivdienst, der in der Aufklärung und Verfolgung von Straftaten nach den Bestimmungen dieses Gesetzes besteht.“
  * § 18 Abs 4 Satz 1: „Auf Antrag einer Gemeinde können die Angehörigen ihres Gemeindewachkörpers der Bezirksverwaltungsbehörde mit deren Zustimmung unterstellt werden, um kriminalpolizeilichen Exekutivdienst zu versehen.“
  * § 18 Abs 4 Satz 2: „Die Unterstellung erfolgt mit Verordnung des Landespolizeidirektors nach Anhörung der Oberstaatsanwaltschaft, in deren Sprengel sich die Gemeinde befindet.“
  * § 18 Abs 4 Satz 3: „Die Unterstellung ist durch Verordnung des Landespolizeidirektors“
  * § 18 Abs 4 Z 1: „auf Antrag der Gemeinde oder“
  * § 18 Abs 4 Z 2: „auf Antrag der Bezirksverwaltungsbehörde oder der Oberstaatsanwaltschaft, in deren Sprengel sich die Gemeinde befindet, soweit festgestellt wird, dass der Gemeindewachkörper die ihm übertragene Aufgabe nicht erfüllt,“
  * § 18 Abs 4 Schlussteil: „aufzuheben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, 4 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen, weil sie die Geschäftsverteilung der Gerichte vor der Strafprozessreform betreffen (Untersuchungsrichter, Ersatzbeisitzer, Personalsenat; der Gerichtsteil des früheren § 18 gehört nicht zum geltenden Text): RS0053588, RS0053552, RS0053555.

* **OGH RS0133111** (`ECLI:AT:OGH0002:2020:RS0133111`): Ein Polizeibeamter des Einsatzkommandos Cobra, der von den Ermittlungsbeamten der Kriminalpolizei bei der Aufklärung des Sachverhalts zur Unterstützung beigezogen wurde, hat (auch) kriminalpolizeilichen Exekutivdienst versehen und war im Verfahren Organ der Kriminalpolizei. Das Modell bildet das als Anwendungsfall von `exekutivdienstVersehen` ab (Organ des Sicherheitsdienstes, Tätigkeit der Aufklärung), ohne eigenen Satz zum Einsatzkommando; die Befangenheit als Sachverständiger in der Hauptverhandlung steht in den §§ 126, 47 (nicht Teil dieses Pakets).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚soweit festgestellt wird‘ (§ 18 Abs 4 Z 2):** Der Text sagt nicht, wer feststellt und in welcher Form; das Modell nimmt die Feststellung als Tatsache (nichterfuellungFestgestellt).
* **‚können … unterstellt werden‘ (§ 18 Abs 4 Satz 1):** Der Text räumt ein Können ein, nennt aber keine Fälle, in denen die Unterstellung zu erfolgen hat. Das Modell rechnet die Voraussetzungen als notwendig (nicht erfüllt: ausgeschlossen) und lässt bei erfüllten Voraussetzungen die Entscheidung offen (nicht geregelt).

## Befunde

* **Exekutivdienst (`exekutivdienst_beispiele`):** Organe des öffentlichen Sicherheitsdienstes, die Straftaten aufklären oder verfolgen, versehen den kriminalpolizeilichen Exekutivdienst.
* **Unterstellung (`unterstellung_notwendige_bedingungen`):** Antrag der Gemeinde, Zustimmung der Bezirksverwaltungsbehörde, Verordnung des Landespolizeidirektors und vorherige Anhörung der Oberstaatsanwaltschaft sind alle notwendig.
* **Aufhebung (`aufhebung_unterstellung_beispiele`, `aufhebung_gemeinde_ohne_feststellung`):** Auf Antrag der Gemeinde ist aufzuheben, auf Antrag der Bezirksverwaltungsbehörde oder der Oberstaatsanwaltschaft nur bei festgestellter Nichterfüllung.

**Annahmen:** Die Tätigkeit wird als Aufklärung oder Verfolgung von Straftaten oder als sonstige Tätigkeit eingeordnet; die Einordnung ist Eingabe.

## Mutationstest

`tools/mutiere.py` (`-j 2`, `~/scratch/mut/s01x/`, Stand nach dem Fix vom 19. Dezember 2026): 12 Mutanten, 12 gültig, 12 getötet, 0 überlebt, 0 ungültig.

Satz ohne brechenden Mutanten: `aufhebung_gemeinde_ohne_feststellung` (der Parameter wirkt bei anderen Antragstellern; ein Handmutant, der die Feststellung im Gemeindefall wirksam macht, wird durch `aufhebung_unterstellung_beispiele` getötet). ‚cobra_beamter_ist_kriminalpolizei‘ ist gestrichen (Anwendungsfall im Docstring von `exekutivdienstVersehen`).

## Nicht modelliert

* @nicht-modelliert p18/abs1: Begriffsbestimmung (Kriminalpolizei als Wahrnehmung von Aufgaben im Dienst der Strafrechtspflege nach der Kompetenznorm des B-VG) ohne Zahl, Frist, Ausnahme oder Rechtsfolge.
* @nicht-modelliert p18/abs2: Verweis auf die Organisation und örtliche Zuständigkeit der Sicherheitsbehörden nach dem Sicherheitspolizeigesetz; es gibt keine Rechenregel in diesem Satz, die Organisation steht im Sicherheitspolizeigesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18 StPO, OGH RS0133111 | `exekutivdienst_beispiele`, `unterstellung_notwendige_bedingungen`, `aufhebung_unterstellung_beispiele`

namespace AustrianLawLean.StPO.Kriminalpolizei

open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Die Tätigkeit eines Organs im Verfahren. -/
inductive Taetigkeit where
  | aufklaerungStraftat
  | verfolgungStraftat
  | sonstige
  deriving DecidableEq, Repr

/-- § 18 Abs 3: Die Organe des öffentlichen Sicherheitsdienstes versehen den kriminalpolizeilichen Exekutivdienst, der in der Aufklärung und Verfolgung von
    Straftaten nach den Bestimmungen dieses Gesetzes besteht. Ein Organ des Sicherheitsdienstes, das Straftaten aufklärt oder verfolgt, versieht ihn
    (besteht); sonst sagt Abs 3 nichts (nicht geregelt). RS0133111 ist ein Anwendungsfall: Ein zur Aufklärung beigezogener Polizeibeamter des Einsatzkommandos
    Cobra ist Organ des Sicherheitsdienstes und klärt eine Straftat auf; das Modell hat dafür keinen eigenen Satz (die Eingaben sind `true` und
    `Taetigkeit.aufklaerungStraftat`).
    * @key p18/abs3 -/
def exekutivdienstVersehen (organDesSicherheitsdienstes : Bool) (t : Taetigkeit) : Ausgang :=
  match t with
  | .sonstige => .nichtGeregelt
  | _ => if organDesSicherheitsdienstes then .besteht else .nichtGeregelt

/-- Beispiele zu Abs 3. -/
theorem exekutivdienst_beispiele :
    exekutivdienstVersehen true .aufklaerungStraftat = .besteht ∧ exekutivdienstVersehen true .verfolgungStraftat = .besteht ∧
    exekutivdienstVersehen true .sonstige = .nichtGeregelt ∧ exekutivdienstVersehen false .aufklaerungStraftat = .nichtGeregelt := by
  decide

/-- Wer den Antrag stellt. -/
inductive Antragsteller where
  | gemeinde
  | bezirksverwaltungsbehoerde
  | oberstaatsanwaltschaft
  deriving DecidableEq, Repr

/-- § 18 Abs 4 Satz 1 und 2: Auf Antrag einer Gemeinde können die Angehörigen ihres Gemeindewachkörpers der Bezirksverwaltungsbehörde mit deren Zustimmung
    unterstellt werden, um kriminalpolizeilichen Exekutivdienst zu versehen; die Unterstellung erfolgt mit Verordnung des Landespolizeidirektors nach
    Anhörung der Oberstaatsanwaltschaft. Antrag, Zustimmung, Verordnung und Anhörung sind alle notwendig (fehlt eines: ausgeschlossen); sind alle erfüllt,
    folgt daraus allein nichts (nicht geregelt: ‚können‘).
    * @key p18/abs4/satz1
    * @key p18/abs4/satz2 -/
def unterstellungZulaessig (antragDerGemeinde zustimmungBezirksverwaltungsbehoerde verordnungLandespolizeidirektor anhoerungOberstaatsanwaltschaft : Bool) : Ausgang :=
  if antragDerGemeinde && zustimmungBezirksverwaltungsbehoerde && verordnungLandespolizeidirektor && anhoerungOberstaatsanwaltschaft
  then .nichtGeregelt else .ausgeschlossen

/-- Jede der vier Voraussetzungen ist notwendig; alle zusammen entscheiden nichts. -/
theorem unterstellung_notwendige_bedingungen :
    unterstellungZulaessig true true true true = .nichtGeregelt ∧ unterstellungZulaessig false true true true = .ausgeschlossen ∧
    unterstellungZulaessig true false true true = .ausgeschlossen ∧ unterstellungZulaessig true true false true = .ausgeschlossen ∧
    unterstellungZulaessig true true true false = .ausgeschlossen := by
  decide

/-- § 18 Abs 4 Satz 3 mit Z 1, Z 2 und Schlussteil: Die Unterstellung ist durch Verordnung des Landespolizeidirektors auf Antrag der Gemeinde oder auf
    Antrag der Bezirksverwaltungsbehörde oder der Oberstaatsanwaltschaft, soweit festgestellt wird, dass der Gemeindewachkörper die ihm übertragene Aufgabe
    nicht erfüllt, aufzuheben. Auf Antrag der Gemeinde besteht die Pflicht zur Aufhebung immer; auf Antrag einer der beiden anderen Stellen nur, wenn die
    Nichterfüllung festgestellt ist; ohne Antrag sagt Satz 3 nichts (nicht geregelt).
    * @key p18/abs4/satz3
    * @key p18/abs4/z1
    * @key p18/abs4/z2
    * @key p18/abs4/s1 -/
def aufhebungGeboten (antrag : Option Antragsteller) (nichterfuellungFestgestellt : Bool) : Ausgang :=
  match antrag with
  | none => .nichtGeregelt
  | some .gemeinde => .besteht
  | some _ => if nichterfuellungFestgestellt then .besteht else .nichtGeregelt

/-- Beispiele zur Aufhebung. -/
theorem aufhebung_unterstellung_beispiele :
    aufhebungGeboten (some .gemeinde) false = .besteht ∧
    aufhebungGeboten (some .bezirksverwaltungsbehoerde) true = .besteht ∧
    aufhebungGeboten (some .oberstaatsanwaltschaft) true = .besteht ∧
    aufhebungGeboten (some .bezirksverwaltungsbehoerde) false = .nichtGeregelt ∧
    aufhebungGeboten none true = .nichtGeregelt := by
  decide

/-- Auf Antrag der Gemeinde ist die Feststellung ohne Bedeutung (Z 1): Der Parameter bleibt dort wirkungslos. -/
theorem aufhebung_gemeinde_ohne_feststellung :
    aufhebungGeboten (some .gemeinde) true = aufhebungGeboten (some .gemeinde) false := rfl

end AustrianLawLean.StPO.Kriminalpolizei
